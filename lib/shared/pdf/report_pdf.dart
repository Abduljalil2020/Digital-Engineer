// ============================================================
//  إنشاء ملف PDF للحصر (عربي، من اليمين للشمال، بخط مضمّن)
//  ومشاركته/حفظه عن طريق share_plus.
// ============================================================
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

/// سطر واحد في جدول المدخلات أو النتائج.
class ReportRow {
  final String label;
  final String value;
  final String unit;
  const ReportRow(this.label, this.value, [this.unit = '']);
}

/// بيانات الحصر اللي هتتكتب في الملف.
class ReportData {
  /// مثال: «حصر خرسانة - أعمدة مستطيلة»
  final String title;

  /// كلمات اسم الملف، مثال: ['حصر', 'خرسانة', 'أعمدة']
  final List<String> fileNameParts;
  final List<ReportRow> inputs;
  final List<ReportRow> results;

  const ReportData({
    required this.title,
    required this.fileNameParts,
    required this.inputs,
    required this.results,
  });
}

/// تنسيق رقم للعرض في الجدول (من غير أصفار زيادة).
String fmtNum(num? v, {int digits = 2}) {
  if (v == null) return '-';
  final s = v.toStringAsFixed(digits);
  if (!s.contains('.')) return s;
  return s.replaceFirst(RegExp(r'\.?0+$'), '');
}

const _appName = 'المهندس الإلكتروني الشامل';
const _footer = 'تم الحساب بتطبيق المهندس الإلكتروني الشامل - متاح على ';

const _primary = PdfColor.fromInt(0xff7A87FB);
const _accent = PdfColor.fromInt(0xffE6A500);

String _dateString(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// اسم الملف: حصر_خرسانة_أعمدة_2026-11-01.pdf
String reportFileName(ReportData data, [DateTime? date]) {
  final parts = [...data.fileNameParts, _dateString(date ?? DateTime.now())];
  return '${parts.map((p) => p.trim().replaceAll(RegExp(r'\s+'), '_')).join('_')}.pdf';
}

/// بيبني ملف الـ PDF ويرجّع البايتات.
/// [regularFont] و[boldFont] و[logo] اختيارية عشان الاختبارات؛
/// في التطبيق بتتقري من الـ assets.
Future<Uint8List> buildReportPdf(
  ReportData data, {
  DateTime? date,
  ByteData? regularFont,
  ByteData? boldFont,
  ByteData? latinFont,
  Uint8List? logo,
}) async {
  regularFont ??=
      await rootBundle.load('assets/fonts/NotoNaskhArabic-Regular.ttf');
  boldFont ??= await rootBundle.load('assets/fonts/NotoNaskhArabic-Bold.ttf');
  logo ??= (await rootBundle.load('assets/images/others/app_logo.png'))
      .buffer
      .asUint8List();

  // خط احتياطي للحروف اللاتينية والرموز (- / ³ Google Play)
  latinFont ??=
      await rootBundle.load('assets/fonts/IBMPlexSansArabic-Regular.ttf');

  final regular = pw.Font.ttf(regularFont);
  final bold = pw.Font.ttf(boldFont);
  final latin = pw.Font.ttf(latinFont);
  final d = date ?? DateTime.now();

  final doc = pw.Document(
    title: data.title,
    author: _appName,
    creator: _appName,
    theme: pw.ThemeData.withFont(
        base: regular, bold: bold, fontFallback: [latin]),
  );

  pw.Widget table(String heading, List<ReportRow> rows) {
    final headerStyle = pw.TextStyle(
        font: bold, fontSize: 12, color: PdfColors.white);
    const cellStyle = pw.TextStyle(fontSize: 12);
    pw.Widget cell(String t, {pw.TextStyle? style, bool center = false}) =>
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: pw.Text(t,
              style: style ?? cellStyle,
              textAlign: center ? pw.TextAlign.center : pw.TextAlign.right),
        );
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(heading,
            style: pw.TextStyle(font: bold, fontSize: 15, color: _primary)),
        pw.SizedBox(height: 6),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.6),
          // RTL: العمود الأول من اليمين هو البيان
          columnWidths: const {
            0: pw.FlexColumnWidth(5),
            1: pw.FlexColumnWidth(2.5),
            2: pw.FlexColumnWidth(2),
          },
          children: [
            pw.TableRow(
              decoration: const pw.BoxDecoration(color: _primary),
              children: [
                cell('البيان', style: headerStyle),
                cell('القيمة', style: headerStyle, center: true),
                cell('الوحدة', style: headerStyle, center: true),
              ],
            ),
            for (var i = 0; i < rows.length; i++)
              pw.TableRow(
                decoration: pw.BoxDecoration(
                    color: i.isOdd ? PdfColors.grey100 : PdfColors.white),
                children: [
                  cell(rows[i].label),
                  cell(rows[i].value, center: true),
                  cell(rows[i].unit.isEmpty ? '-' : rows[i].unit,
                      center: true),
                ],
              ),
          ],
        ),
      ],
    );
  }

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      textDirection: pw.TextDirection.rtl,
      margin: const pw.EdgeInsets.fromLTRB(36, 36, 36, 30),
      header: (ctx) => pw.Container(
        padding: const pw.EdgeInsets.only(bottom: 10),
        margin: const pw.EdgeInsets.only(bottom: 16),
        decoration: const pw.BoxDecoration(
          border: pw.Border(bottom: pw.BorderSide(color: _accent, width: 2)),
        ),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.Image(pw.MemoryImage(logo!), width: 52, height: 52),
            pw.SizedBox(width: 12),
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(_appName,
                      style: pw.TextStyle(
                          font: bold, fontSize: 18, color: _primary)),
                  pw.SizedBox(height: 2),
                  pw.Text('تقرير حصر كميات',
                      style: const pw.TextStyle(
                          fontSize: 11, color: PdfColors.grey700)),
                ],
              ),
            ),
          ],
        ),
      ),
      footer: (ctx) => pw.Container(
        alignment: pw.Alignment.center,
        padding: const pw.EdgeInsets.only(top: 8),
        decoration: const pw.BoxDecoration(
          border:
              pw.Border(top: pw.BorderSide(color: PdfColors.grey400, width: 0.5)),
        ),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.center,
          children: [
            pw.Text(_footer,
                style:
                    const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
            pw.Text('Google Play',
                textDirection: pw.TextDirection.ltr,
                style: pw.TextStyle(
                    font: latin, fontSize: 9, color: PdfColors.grey700)),
          ],
        ),
      ),
      build: (ctx) => [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(data.title, style: pw.TextStyle(font: bold, fontSize: 17)),
            pw.Row(children: [
              pw.Text('التاريخ: ', style: const pw.TextStyle(fontSize: 11)),
              // الأرقام بالترتيب الطبيعي (سنة-شهر-يوم)
              pw.Text(_dateString(d),
                  textDirection: pw.TextDirection.ltr,
                  style: const pw.TextStyle(fontSize: 11)),
            ]),
          ],
        ),
        pw.SizedBox(height: 18),
        table('المدخلات', data.inputs),
        pw.SizedBox(height: 22),
        table('النتائج', data.results),
      ],
    ),
  );
  return doc.save();
}

/// بيعمل الملف ويفتح شاشة المشاركة (واتساب، إيميل، حفظ في الملفات...).
/// على الويب بينزّل الملف أو يفتح المشاركة لو المتصفح بيدعمها.
Future<void> exportAndShareReport(ReportData data) async {
  final bytes = await buildReportPdf(data);
  final name = reportFileName(data);
  final file = XFile.fromData(bytes, mimeType: 'application/pdf', name: name);
  try {
    await SharePlus.instance.share(ShareParams(
      files: [file],
      fileNameOverrides: [name],
      subject: data.title,
    ));
  } catch (e) {
    debugPrint('PDF share failed: $e');
    rethrow;
  }
}
