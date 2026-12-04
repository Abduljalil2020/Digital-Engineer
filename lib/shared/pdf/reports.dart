// تعريف محتوى ملف الـ PDF لكل شاشة حساب (المدخلات والنتائج بوحداتها).
// الأرقام بتتعرض بنفس دقة الشاشة.
import '../cubit/cubit.dart';
import 'report_pdf.dart';

String _f(dynamic v, int digits) =>
    v is num ? v.toStringAsFixed(digits) : '-';
String _in(dynamic v) => v is num ? fmtNum(v, digits: 3) : '-';

const _m = 'متر';
const _m2 = 'م²';
const _m3 = 'م³';
const _bag = 'شكارة';
const _kg = 'كجم';
const _mm = 'مم';
const _kgm3 = 'كجم/م³';
const _no = 'عدد';

List<ReportRow> _concreteResults(
        dynamic vol, dynamic cement, dynamic gravel, dynamic sand, dynamic water) =>
    [
      ReportRow('كمية الخرسانة', _f(vol, 1), _m3),
      ReportRow('كمية الأسمنت', _f(cement, 1), _bag),
      ReportRow('كمية الزلط', _f(gravel, 1), _m3),
      ReportRow('كمية الرمل', _f(sand, 1), _m3),
      ReportRow('كمية المياه', _f(water, 1), _m3),
    ];

class Reports {
  // ------------------------- الخرسانة -------------------------
  static ReportData rectColumn(AppCubit c) => ReportData(
        title: 'حصر خرسانة - أعمدة مستطيلة',
        fileNameParts: ['حصر', 'خرسانة', 'أعمدة'],
        inputs: [
          ReportRow('طول القطاع', _in(c.recColumnLength), _m),
          ReportRow('عرض القطاع', _in(c.recColumnWidth), _m),
          ReportRow('ارتفاع العمود', _in(c.recColumnHeight), _m),
          ReportRow('عدد الأعمدة', _in(c.recColumnNumber), _no),
          ReportRow('المحتوى الأسمنتي', _in(c.recColumnCementRatio), _kgm3),
        ],
        results: _concreteResults(c.recColumnConcVol, c.cementRecColumnVol,
            c.gravelRecColumnVol, c.sandRecColumnVol, c.waterRecColumnVol),
      );

  static ReportData circColumn(AppCubit c) => ReportData(
        title: 'حصر خرسانة - أعمدة دائرية',
        fileNameParts: ['حصر', 'خرسانة', 'أعمدة', 'دائرية'],
        inputs: [
          ReportRow('نصف القطر', _in(c.cirqColumnDiameter), _m),
          ReportRow('ارتفاع العمود', _in(c.cirqColumnHeight), _m),
          ReportRow('عدد الأعمدة', _in(c.cirqColumnNumber), _no),
          ReportRow('المحتوى الأسمنتي', _in(c.cirqColumnCementRatio), _kgm3),
        ],
        results: _concreteResults(
            c.cirqColumnConcVolume,
            c.cementCircleColumnVol,
            c.gravelCirqColumnVolume,
            c.sandCircleColumnVol,
            c.waterCircleColumnVol),
      );

  static ReportData footing(AppCubit c) => ReportData(
        title: 'حصر خرسانة - قواعد',
        fileNameParts: ['حصر', 'خرسانة', 'قواعد'],
        inputs: [
          ReportRow('الطول', _in(c.footLength), _m),
          ReportRow('العرض', _in(c.footWidth), _m),
          ReportRow('الارتفاع', _in(c.footHeight), _m),
          ReportRow('عدد القواعد', _in(c.footNumber), _no),
          ReportRow('المحتوى الأسمنتي', _in(c.footCementRatio), _kgm3),
        ],
        results: _concreteResults(c.concVol, c.cementFootVol, c.gravelFootVol,
            c.sandFootVol, c.waterFootVol),
      );

  static ReportData beam(AppCubit c) => ReportData(
        title: 'حصر خرسانة - كمرات',
        fileNameParts: ['حصر', 'خرسانة', 'كمرات'],
        inputs: [
          ReportRow('الطول', _in(c.beamLength), _m),
          ReportRow('العرض', _in(c.beamWidth), _m),
          ReportRow('الارتفاع', _in(c.beamHeight), _m),
          ReportRow('عدد الكمرات', _in(c.beamNumber), _no),
          ReportRow('المحتوى الأسمنتي', _in(c.beamCementRatio), _kgm3),
        ],
        results: _concreteResults(c.beamConcVol, c.cementBeamVol,
            c.gravelBeamVol, c.sandBeamVol, c.waterBeamVol),
      );

  static ReportData slab(AppCubit c) => ReportData(
        title: 'حصر خرسانة - بلاطات السقف',
        fileNameParts: ['حصر', 'خرسانة', 'بلاطات'],
        inputs: [
          ReportRow('الطول', _in(c.slabLength), _m),
          ReportRow('العرض', _in(c.slabWidth), _m),
          ReportRow('سمك البلاطة', _in(c.slabHeight), _m),
          ReportRow('عدد البلاطات', _in(c.slabNumber), _no),
          ReportRow('المحتوى الأسمنتي', _in(c.slabCementRatio), _kgm3),
        ],
        results: _concreteResults(c.slabConcVol, c.cementSlabVol,
            c.gravelSlabVol, c.sandSlabVol, c.waterSlabVol),
      );

  // ------------------------- الحفر -------------------------
  static ReportData excavation(AppCubit c) => ReportData(
        title: 'حصر أعمال الحفر',
        fileNameParts: ['حصر', 'حفر'],
        inputs: [
          ReportRow('الطول', _in(c.excLength), _m),
          ReportRow('العرض', _in(c.excWidth), _m),
          ReportRow('العمق', _in(c.excHeight), _m),
        ],
        results: [ReportRow('حجم الحفر', _f(c.excVolume, 2), _m3)],
      );

  // ------------------------- الحديد -------------------------
  static ReportData footingSteel(AppCubit c) => ReportData(
        title: 'حصر حديد - قواعد',
        fileNameParts: ['حصر', 'حديد', 'قواعد'],
        inputs: [
          ReportRow('طول السيخ (الاتجاه الطولي)', _in(c.footLengthStLe), _m),
          ReportRow('عدد الأسياخ (الاتجاه الطولي)', _in(c.footBarNumStLe), _no),
          ReportRow('قطر السيخ (الاتجاه الطولي)', _in(c.footBarDiameterLe), _mm),
          ReportRow('طول السيخ (الاتجاه العرضي)', _in(c.footLengthStWi), _m),
          ReportRow('عدد الأسياخ (الاتجاه العرضي)', _in(c.footBarNumStWi), _no),
          ReportRow('قطر السيخ (الاتجاه العرضي)', _in(c.footBarDiameterWi), _mm),
          ReportRow('عدد القواعد', _in(c.footNumberSt), _no),
        ],
        results: [ReportRow('وزن حديد التسليح', _f(c.footSteelWeight, 2), _kg)],
      );

  static ReportData beamSteel(AppCubit c) => ReportData(
        title: 'حصر حديد - كمرات',
        fileNameParts: ['حصر', 'حديد', 'كمرات'],
        inputs: [
          ReportRow('طول الكمرة', _in(c.beamLengthSt), _m),
          ReportRow('عدد الأسياخ في الكمرة', _in(c.beamBarNumSt), _no),
          ReportRow('قطر السيخ', _in(c.beamDiameterSt), _mm),
          ReportRow('قطر حديد الكانات', _in(c.beamDiameterStirupSt), _mm),
          ReportRow('عدد الكانات في المتر', _in(c.beamStirupNumSt), _no),
          ReportRow('طول الكانة', _in(c.beamStirupLengthSt), _m),
        ],
        results: [
          ReportRow('وزن حديد التسليح', _f(c.beamWeightSteel, 2), _kg),
          ReportRow('وزن حديد الكانات', _f(c.beamWeightStirupSt, 2), _kg),
        ],
      );

  static ReportData columnSteel(AppCubit c) => ReportData(
        title: 'حصر حديد - أعمدة',
        fileNameParts: ['حصر', 'حديد', 'أعمدة'],
        inputs: [
          ReportRow('طول العمود', _in(c.columnLengthSt), _m),
          ReportRow('عدد الأسياخ في العمود', _in(c.columnBarNumSt), _no),
          ReportRow('قطر السيخ', _in(c.columnDiameterSt), _mm),
          ReportRow('قطر حديد الكانات', _in(c.columnDiameterStirupSt), _mm),
          ReportRow('عدد الكانات في المتر', _in(c.columnStirupNumSt), _no),
          ReportRow('طول الكانة', _in(c.columnStirupLengthSt), _m),
        ],
        results: [
          ReportRow('وزن حديد التسليح', _f(c.columnWeightSteel, 2), _kg),
          ReportRow('وزن حديد الكانات', _f(c.columnWeightStirupSt, 2), _kg),
        ],
      );

  static ReportData solidSlabSteel(AppCubit c) => ReportData(
        title: 'حصر حديد - بلاطات كمرية (مصمتة)',
        fileNameParts: ['حصر', 'حديد', 'بلاطات', 'كمرية'],
        inputs: [
          ReportRow('الطول', _in(c.solidSlabLengthStLe), _m),
          ReportRow('عدد الأسياخ في المتر (طولي)', _in(c.solidSlabBarNumStLe), _no),
          ReportRow('طول السيخ (طولي)', _in(c.solidSlabBarLengthLe), _m),
          ReportRow('قطر السيخ (طولي)', _in(c.solidSlabBarDiameterLe), _mm),
          ReportRow('العرض', _in(c.solidSlabLengthStWi), _m),
          ReportRow('عدد الأسياخ في المتر (عرضي)', _in(c.solidSlabBarNumStWi), _no),
          ReportRow('طول السيخ (عرضي)', _in(c.solidSlabBarLengthWi), _m),
          ReportRow('قطر السيخ (عرضي)', _in(c.solidSlabBarDiameterWi), _mm),
          ReportRow('الطول الكلي للحديد الإضافي',
              _in(c.solidSlabAdditionalLengthStLe), _m),
          ReportRow('قطر الحديد الإضافي',
              _in(c.solidSlabAdditionalDiameterStLe), _mm),
        ],
        results: [
          ReportRow('وزن حديد التسليح', _f(c.solidSlabSteelWeight, 2), _kg),
          ReportRow(
              'وزن الحديد الإضافي', _f(c.solidSlabAdditionalSteelWeight, 2), _kg),
        ],
      );

  static ReportData flatSlabSteel(AppCubit c) => ReportData(
        title: 'حصر حديد - بلاطات لاكمرية (فلات سلاب)',
        fileNameParts: ['حصر', 'حديد', 'فلات', 'سلاب'],
        inputs: [
          ReportRow('سفلي - الطول', _in(c.flatSlabLengthStLeDown), _m),
          ReportRow('سفلي - عدد الأسياخ في المتر (طولي)',
              _in(c.flatSlabBarNumStLeDown), _no),
          ReportRow('سفلي - طول السيخ (طولي)', _in(c.flatSlabBarLengthStLeDown), _m),
          ReportRow('سفلي - قطر السيخ (طولي)', _in(c.flatSlabBarDiameterLeDown), _mm),
          ReportRow('سفلي - العرض', _in(c.flatSlabLengthStWiDown), _m),
          ReportRow('سفلي - عدد الأسياخ في المتر (عرضي)',
              _in(c.flatSlabBarNumStWiDown), _no),
          ReportRow('سفلي - طول السيخ (عرضي)', _in(c.flatSlabBarLengthStWiDown), _m),
          ReportRow('سفلي - قطر السيخ (عرضي)', _in(c.flatSlabBarDiameterWiDown), _mm),
          ReportRow('علوي - الطول', _in(c.flatSlabLengthStLeUp), _m),
          ReportRow('علوي - عدد الأسياخ في المتر (طولي)',
              _in(c.flatSlabBarNumStLeUp), _no),
          ReportRow('علوي - طول السيخ (طولي)', _in(c.flatSlabBarLengthStLeUp), _m),
          ReportRow('علوي - قطر السيخ (طولي)', _in(c.flatSlabBarDiameterLeUp), _mm),
          ReportRow('علوي - العرض', _in(c.flatSlabLengthStWiUp), _m),
          ReportRow('علوي - عدد الأسياخ في المتر (عرضي)',
              _in(c.flatSlabBarNumStWiUp), _no),
          ReportRow('علوي - طول السيخ (عرضي)', _in(c.flatSlabBarLengthStWiUp), _m),
          ReportRow('علوي - قطر السيخ (عرضي)', _in(c.flatSlabBarDiameterWiUp), _mm),
          ReportRow('الطول الكلي للحديد الإضافي',
              _in(c.flatSlabAdditionalLengthStLe), _m),
          ReportRow('قطر الحديد الإضافي',
              _in(c.flatSlabAdditionalDiameterStLe), _mm),
        ],
        results: [
          ReportRow('وزن حديد الطبقة السفلية', _f(c.flatSlabSteelWeightDown, 2), _kg),
          ReportRow('وزن حديد الطبقة العلوية', _f(c.flatSlabSteelWeightUp, 2), _kg),
          ReportRow(
              'وزن الحديد الإضافي', _f(c.flatSlabAdditionalSteelWeight, 2), _kg),
        ],
      );

  // ------------------------- الطوب -------------------------
  static ReportData brickM2(AppCubit c) => ReportData(
        title: 'حصر مباني الطوب (بالمساحة)',
        fileNameParts: ['حصر', 'طوب', 'مساحة'],
        inputs: [
          ReportRow('طول البلوك', _in(c.blokLength), _m),
          ReportRow('ارتفاع البلوك', _in(c.blokHeight), _m),
          ReportRow('طول الجدار', _in(c.wallLength), _m),
          ReportRow('ارتفاع الجدار', _in(c.wallHeight), _m),
        ],
        results: [
          ReportRow('مساحة المباني', _f(c.buildingArea, 1), _m2),
          ReportRow('عدد الطوب المطلوب', _f(c.brickNumber, 1), 'طوبة'),
        ],
      );

  static ReportData brickM3(AppCubit c) => ReportData(
        title: 'حصر مباني الطوب (بالحجم)',
        fileNameParts: ['حصر', 'طوب', 'حجم'],
        inputs: [
          ReportRow('طول البلوك', _in(c.blokLengthM3), _m),
          ReportRow('عرض البلوك', _in(c.blokWidthM3), _m),
          ReportRow('ارتفاع البلوك', _in(c.blokHeightM3), _m),
          ReportRow('طول الجدار', _in(c.wallLengthM3), _m),
          ReportRow('ارتفاع الجدار', _in(c.wallHeightM3), _m),
          ReportRow('عرض الجدار', _in(c.wallWidthM3), _m),
        ],
        results: [
          ReportRow('حجم المباني', _f(c.buildingVolumeM3, 2), _m3),
          ReportRow('عدد الطوب المطلوب', _f(c.brickNumberM3, 2), 'طوبة'),
        ],
      );
}
