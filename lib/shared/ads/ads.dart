// ============================================================
//  إعلانات AdMob
//  - بانر صغير بيتحط تحت النتايج في شاشات الحساب (AdBanner).
//  - إعلان ملء الشاشة (Interstitial) بعد كل 5 ضغطات «احسب»
//    وبحد أدنى 3 دقايق بين كل إعلان والتاني، ومش بيظهر في أول دقيقة.
//  - الإعلانات مقفولة تمامًا على الويب وأي منصة غير Android.
//
//  أرقام الوحدات:
//  - في الـ release (الملف اللي بيترفع على Play): الأرقام الحقيقية.
//  - في الـ debug/profile (وانت بتجرّب): Test IDs من جوجل تلقائيًا،
//    عشان ماتظهرش إعلانات حقيقية وتدوس عليها بالغلط.
//  الـ App ID بيتحدد بنفس الطريقة في android/app/build.gradle.kts.
// ============================================================
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsConfig {
  /// true في الـ release بس.
  static const bool useRealAds = kReleaseMode;

  /// وحدة البانر.
  static const String bannerUnitId = useRealAds
      ? 'ca-app-pub-4208050862412763/7142030283'
      : 'ca-app-pub-3940256099942544/6300978111'; // Test

  /// وحدة الإعلان البيني Interstitial.
  static const String interstitialUnitId = useRealAds
      ? 'ca-app-pub-4208050862412763/2875482216'
      : 'ca-app-pub-3940256099942544/1033173712'; // Test

  /// وحدة إعلان المكافأة Rewarded لتصدير PDF.
  static const String rewardedUnitId = useRealAds
      ? 'ca-app-pub-4208050862412763/9203544855'
      : 'ca-app-pub-3940256099942544/5224354917'; // Test

  /// كل كام ضغطة «احسب» يظهر إعلان ملء الشاشة.
  static const int calculationsPerInterstitial = 5;

  /// أقل وقت بين إعلانين ملء شاشة.
  static const Duration minInterstitialGap = Duration(minutes: 3);

  /// مفيش إعلان ملء شاشة في أول دقيقة من فتح التطبيق.
  static const Duration noInterstitialAtStart = Duration(minutes: 1);
}

/// الإعلانات شغالة على Android بس (مقفولة على الويب).
bool get adsSupported =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

class AdsManager {
  AdsManager._();
  static final AdsManager instance = AdsManager._();

  bool _ready = false;
  InterstitialAd? _interstitial;
  int _calcCount = 0;
  final DateTime _appStart = DateTime.now();
  DateTime? _lastInterstitial;

  bool get isReady => _ready;

  /// بتتنادي مرة واحدة في main(). بتطلب موافقة المستخدم (GDPR) لو مطلوبة،
  /// وبعدين بتشغّل مكتبة الإعلانات.
  // ---- تجربة فورم الموافقة من مصر (debug بس) ----
  // بتشتغل بس في نسخة debug ولما تبعت الـ hashed ID بتاع الموبايل:
  //   flutter run --dart-define=UMP_TEST_DEVICE=<ID> --dart-define=UMP_RESET=true
  // UMP_RESET=true بيمسح الموافقة القديمة عشان الفورم يظهر كل مرة.
  // في الـ release الكود ده مالوش أي تأثير.
  static const String _umpTestDevice = String.fromEnvironment('UMP_TEST_DEVICE');
  static const bool _umpReset = bool.fromEnvironment('UMP_RESET');
  static bool get _umpDebug => kDebugMode && _umpTestDevice.isNotEmpty;

  Future<void> init() async {
    if (!adsSupported) return;
    if (kDebugMode) debugPrint('[UMP] init start, debugEea=$_umpDebug');
    try {
      if (_umpDebug && _umpReset) {
        await ConsentInformation.instance.reset();
        if (kDebugMode) debugPrint('[UMP] reset done');
      }
      ConsentInformation.instance.requestConsentInfoUpdate(
        _umpDebug
            ? ConsentRequestParameters(
                consentDebugSettings: ConsentDebugSettings(
                  debugGeography: DebugGeography.debugGeographyEea,
                  testIdentifiers: [_umpTestDevice],
                ),
              )
            : ConsentRequestParameters(),
        () async {
          if (kDebugMode) {
            debugPrint('[UMP] update OK, status='
                '${await ConsentInformation.instance.getConsentStatus()} '
                'formAvailable='
                '${await ConsentInformation.instance.isConsentFormAvailable()}');
          }
          // بيستنى لحد ما المستخدم يقفل الفورم (لو ظهرت)
          await ConsentForm.loadAndShowConsentFormIfRequired((err) {
            if (err != null) {
              debugPrint('[UMP] form error ${err.errorCode}: ${err.message}');
            }
          });
          await _refreshPrivacyOptionsStatus();
          await _startSdkIfAllowed();
        },
        (err) {
          debugPrint('[UMP] update failed ${err.errorCode}: ${err.message}');
          _startSdkIfAllowed();
        },
      );
    } catch (e) {
      debugPrint('Ads init failed: $e');
    }
  }

  // ---------------- إعدادات الخصوصية (UMP) ----------------
  final ValueNotifier<bool> _privacyOptionsRequired = ValueNotifier(false);

  /// true لو المستخدم (أوروبا/بريطانيا/سويسرا) لازم يقدر يغيّر موافقته
  /// من جوه التطبيق. الزرار في القائمة بيظهر بس لما دي تبقى true.
  ValueListenable<bool> get privacyOptionsRequired => _privacyOptionsRequired;

  Future<void> _refreshPrivacyOptionsStatus() async {
    try {
      final status =
          await ConsentInformation.instance.getPrivacyOptionsRequirementStatus();
      _privacyOptionsRequired.value =
          status == PrivacyOptionsRequirementStatus.required;
    } catch (e) {
      debugPrint('Privacy options status failed: $e');
    }
  }

  /// بتفتح فورم «إعدادات الخصوصية» عشان المستخدم يغيّر موافقته.
  Future<void> showPrivacyOptions() async {
    if (!adsSupported) return;
    await ConsentForm.showPrivacyOptionsForm((err) {
      if (err != null) debugPrint('Privacy options form error: ${err.message}');
    });
    // لو المستخدم وافق دلوقتي بعد ما كان رافض، شغّل الإعلانات
    await _startSdkIfAllowed();
  }

  Future<void> _startSdkIfAllowed() async {
    if (_ready) return;
    final allowed = await ConsentInformation.instance.canRequestAds();
    if (kDebugMode) debugPrint('[UMP] canRequestAds=$allowed');
    if (!allowed) return;
    await MobileAds.instance.initialize();
    _ready = true;
    _readyNotifier.value = true;
    _loadInterstitial();
    _loadRewarded();
  }

  final ValueNotifier<bool> _readyNotifier = ValueNotifier(false);
  ValueListenable<bool> get readyListenable => _readyNotifier;

  void _loadInterstitial() {
    if (!_ready || _interstitial != null) return;
    InterstitialAd.load(
      adUnitId: AdsConfig.interstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _interstitial = ad,
        onAdFailedToLoad: (err) {
          debugPrint('Interstitial failed: $err');
          _interstitial = null;
        },
      ),
    );
  }

  // ---------------- Rewarded (تصدير PDF) ----------------
  RewardedAd? _rewarded;
  bool _rewardedLoading = false;

  void _loadRewarded() {
    if (!_ready || _rewarded != null || _rewardedLoading) return;
    _rewardedLoading = true;
    RewardedAd.load(
      adUnitId: AdsConfig.rewardedUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewarded = ad;
          _rewardedLoading = false;
        },
        onAdFailedToLoad: (err) {
          debugPrint('Rewarded failed: $err');
          _rewarded = null;
          _rewardedLoading = false;
        },
      ),
    );
  }

  /// بيعرض إعلان المكافأة، وبعد ما المستخدم يكسب المكافأة (onUserEarnedReward)
  /// ويقفل الإعلان بينفّذ [onReward].
  /// لو مفيش إعلان متاح (ويب، مفيش نت، مااتحملش...) بينفّذ [onReward] على طول
  /// من غير ما يعاقب المستخدم.
  /// لو المستخدم قفل الإعلان قبل ما يخلص، مفيش ملف (بيتنادي [onCancelled]).
  void showRewardedThen({
    required VoidCallback onReward,
    VoidCallback? onCancelled,
  }) {
    final ad = _rewarded;
    if (!adsSupported || !_ready || ad == null) {
      onReward();
      _loadRewarded();
      return;
    }
    _rewarded = null;
    var earned = false;
    var done = false;
    void finish(bool ok) {
      if (done) return;
      done = true;
      ok ? onReward() : onCancelled?.call();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _loadRewarded();
        finish(earned);
      },
      onAdFailedToShowFullScreenContent: (ad, err) {
        ad.dispose();
        _loadRewarded();
        finish(true); // فشل العرض: صدّر عادي
      },
    );
    // إعلان المكافأة ميعدّش في عدّاد الـ Interstitial
    _lastInterstitial = DateTime.now();
    ad.show(onUserEarnedReward: (_, __) => earned = true);
  }

  /// تتنادي بعد كل ضغطة «احسب». بتعرض إعلان ملء الشاشة لو الشروط اتحققت.
  void onCalculatePressed() {
    if (!adsSupported || !_ready) return;
    _calcCount++;
    final now = DateTime.now();
    final enoughPresses =
        _calcCount % AdsConfig.calculationsPerInterstitial == 0;
    final pastStart =
        now.difference(_appStart) >= AdsConfig.noInterstitialAtStart;
    final pastGap = _lastInterstitial == null ||
        now.difference(_lastInterstitial!) >= AdsConfig.minInterstitialGap;
    final ad = _interstitial;
    if (kDebugMode) {
      debugPrint('[Ads] calc #$_calcCount enough=$enoughPresses '
          'pastStart=$pastStart pastGap=$pastGap loaded=${ad != null}');
    }
    if (!enoughPresses || !pastStart || !pastGap || ad == null) {
      _loadInterstitial();
      return;
    }
    _interstitial = null;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (ad, err) {
        ad.dispose();
        _loadInterstitial();
      },
    );
    _lastInterstitial = now;
    ad.show();
  }
}

/// بانر إعلاني بيتحط تحت النتايج، مع مسافة واضحة وكلمة «إعلان»
/// عشان مايتداسش عليه بالغلط (سياسات AdMob).
/// على الويب بيرجع مساحة فاضية.
class AdBanner extends StatefulWidget {
  const AdBanner({super.key});

  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  BannerAd? _ad;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    if (!adsSupported) return;
    if (AdsManager.instance.isReady) {
      _load();
    } else {
      AdsManager.instance.readyListenable.addListener(_onReady);
    }
  }

  void _onReady() {
    if (AdsManager.instance.isReady && _ad == null && mounted) _load();
  }

  void _load() {
    _ad = BannerAd(
      adUnitId: AdsConfig.bannerUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, err) {
          ad.dispose();
          _ad = null;
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    AdsManager.instance.readyListenable.removeListener(_onReady);
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    if (!adsSupported || !_loaded || ad == null) {
      return const SizedBox.shrink();
    }
    return Padding(
      // مسافة كبيرة فوق البانر تفصله عن النتايج والزراير
      padding: const EdgeInsets.only(top: 32, bottom: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('إعلان',
              style: TextStyle(fontSize: 11, color: Colors.black45)),
          const SizedBox(height: 4),
          SizedBox(
            width: ad.size.width.toDouble(),
            height: ad.size.height.toDouble(),
            child: AdWidget(ad: ad),
          ),
        ],
      ),
    );
  }
}
