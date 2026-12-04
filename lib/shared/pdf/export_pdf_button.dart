// زرار «تصدير PDF» اللي بيظهر تحت النتايج في كل شاشة حساب.
// على Android: المستخدم بيختار يشوف إعلان مكافأة قصير، وبعدها الملف بيتعمل.
// على الويب: التصدير على طول من غير إعلان.
import 'package:flutter/material.dart';

import '../ads/ads.dart';
import 'report_pdf.dart';

class ExportPdfButton extends StatefulWidget {
  /// بتتنادي وقت الضغط عشان تاخد آخر قيم المدخلات والنتايج.
  final ReportData Function() buildData;

  const ExportPdfButton({super.key, required this.buildData});

  @override
  State<ExportPdfButton> createState() => _ExportPdfButtonState();
}

class _ExportPdfButtonState extends State<ExportPdfButton> {
  bool _busy = false;

  Future<void> _export() async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final data = widget.buildData();
    setState(() => _busy = true);
    try {
      await exportAndShareReport(data);
    } catch (_) {
      messenger?.showSnackBar(
        const SnackBar(content: Text('حصلت مشكلة في تصدير الملف، حاول تاني')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _onPressed() {
    if (_busy) return;
    AdsManager.instance.showRewardedThen(
      onReward: _export,
      onCancelled: () {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          const SnackBar(
              content: Text('لازم تكمّل الإعلان عشان يتعمل ملف الـ PDF')),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final label =
        adsSupported ? 'شاهد إعلانًا قصيرًا وصدّر PDF' : 'تصدير PDF';
    return Padding(
      // مسافة واضحة عن زرار «احسب» وعن النتايج
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
      child: OutlinedButton.icon(
        onPressed: _busy ? null : _onPressed,
        icon: _busy
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2))
            : const Icon(Icons.picture_as_pdf_outlined),
        label: Text(label,
            style: const TextStyle(
                fontFamily: 'IBMPlexSansArabic', fontSize: 15)),
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xff4a56c9),
          side: const BorderSide(color: Color(0xff7A87FB), width: 1.5),
          minimumSize: const Size.fromHeight(46),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
