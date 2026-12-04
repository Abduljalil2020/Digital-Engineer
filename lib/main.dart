import 'package:bloc/bloc.dart';
import 'package:digital/shared/ads/ads.dart';
import 'package:digital/shared/bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'modules/home/home.dart';

void main() {
  // يجب أن تكون هذه أول سطر لضمان عمل الـ Orientations والـ Plugins
  WidgetsFlutterBinding.ensureInitialized();

  // ضبط المراقب (Observer) بالطريقة الحديثة
  Bloc.observer = MyBlocObserver();

  // تشغيل الإعلانات (Android بس، مقفولة على الويب)
  AdsManager.instance.init();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]).then((_) {
    runApp(MyApp());
  });
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'IBMPlexSansArabic',



      ),
      home:  Splash(),
    );
  }
}

