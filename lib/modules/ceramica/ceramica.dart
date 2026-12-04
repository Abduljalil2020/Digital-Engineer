import '../../shared/pdf/export_pdf_button.dart';
import '../../shared/pdf/report_pdf.dart';
import '../../shared/ads/ads.dart';
import 'package:digital/shared/components/button_component.dart';
import 'package:flutter/material.dart';



class CeramicCalculator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xff7A87FB),
          title: const Text(
            'حصر اعمال السيراميك للغرف',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          centerTitle: true,leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Add the code to handle the back button press
            Navigator.pop(context);
          },
        ),
        ),
        body: CeramicaCalculator(),
      ),
    );
  }
}

class CeramicaCalculator extends StatefulWidget {
  @override
  _CeramicaCalculatorState createState() => _CeramicaCalculatorState();
}

class _CeramicaCalculatorState extends State<CeramicaCalculator> {
  // Room Dimensions
  final roomLengthController = TextEditingController();
  final roomWidthController = TextEditingController();
  final tileWidthController = TextEditingController();
  final tileLengthController = TextEditingController();
  final cutLengthController = TextEditingController();
  // Holes Section

  // Plastering Thickness Section

  // Results
  double ceramicArea = 0;
  double tilesNumbers = 0;

  double sandQuantity = 0;
  double cementQuantity = 0;
  double framLength = 0;
  // double cementQuantity = 0;
  bool showDetails = false; // Added boolean variable for visibility
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Room Dimensions Section and Plastering Thickness Section in a Row
            Column(
              children: [
                Padding(
                  padding:
                  const EdgeInsets.only(top: 5, right: 10, left: 10),
                  child: Row(
                    children: [
                      Expanded(
                          child: Column(
                            children: const [
                              Image(
                                image: AssetImage(
                                    'assets/images/ceramic/ceramica.jpg'),
                              ),
                            ],
                          )),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              child: defaultFormField(
                                controller: roomLengthController,
                                label: 'الطول/متر',
                                prefix: Icons.height,
                                type: TextInputType.number,
                                onChange: (value) {
                                  // cubit.footLength = (num.tryParse(value) ?? 0);
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              child: defaultFormField(
                                controller: roomWidthController,
                                label: 'العرض/متر',
                                prefix: Icons.height,
                                type: TextInputType.number,
                                onChange: (value) {
                                  // cubit.footWidth = (num.tryParse(value) ?? 0);
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              child: defaultFormField(
                                controller: tileLengthController,
                                label: 'طول البلاطة/متر',
                                prefix: Icons.height,
                                type: TextInputType.number,
                                onChange: (value) {
                                  // cubit.footHeight = (num.tryParse(value) ?? 0);
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: defaultFormField(
                          controller: cutLengthController,
                          label: 'خصم فتحة باب للوزر/متر',
                          type: TextInputType.number,
                          onChange: (value) {
                            // cubit.footCementRatio =
                            //     (num.tryParse(value) ?? 0);
                          },
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: defaultFormField(
                          controller: tileWidthController,
                          label: 'عرض البلاطة/متر',
                          prefix: Icons.height,
                          type: TextInputType.number,
                          onChange: (value) {

                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // Holes Section
            // Text('Holes Section:'),
            SizedBox(height: 20),


            // Calculate Button and Results Section
            OctagonButton2(
              onPressed: () {
               calculateCeramicWorkers();
               AdsManager.instance.onCalculatePressed();
               print(double.tryParse(roomLengthController.text));

              },
              text: 'احسب',
              color: Color(0xFFffcc99),
              width: 400,
            ),
            SizedBox(height: 20),
            Text( 'النتيجة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                shadows: [
                  Shadow(
                    offset: Offset(2.0, 2.0),
                    blurRadius: 3.0,
                    color: Colors.grey.withValues(alpha: 0.5),
                  ),
                ],
              ),),
            Center(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: resultTextContainer_scroll(
                          output: ceramicArea.toStringAsFixed(2),
                        ),
                      ),
                      Expanded(
                        child: resultTextContainer_scroll(
                            output: 'المساحةالكلية للسيراميك/م2'),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: resultTextContainer_scroll(
                          output: framLength.toStringAsFixed(2),

                        ),
                      ),
                      Expanded(
                        child: resultTextContainer_scroll(
                            output: 'عدد امتار الوزر/م'),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: resultTextContainer_scroll(
                          output:tilesNumbers.toStringAsFixed(2),
                        ),
                      ),
                      Expanded(
                        child: resultTextContainer_scroll(
                            output: 'عدد السيراميك المطلوب'),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: resultTextContainer_scroll(
                          output: cementQuantity.toStringAsFixed(2),
                        ),
                      ),
                      Expanded(
                        child: resultTextContainer_scroll(
                            output: 'كمية الاسمنت اللازمة/شيكارة'),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: resultTextContainer_scroll(
                          output: sandQuantity.toStringAsFixed(2),
                        ),
                      ),
                      Expanded(
                        child: resultTextContainer_scroll(
                            output: 'كمية الرمل اللازمة /متر3'),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ),
                ExportPdfButton(buildData: _reportData),
                const AdBanner(),
              ],
        ),
      ),
    );
  }




  // محتوى ملف الـ PDF
  ReportData _reportData() {
    String v(TextEditingController c) =>
        fmtNum(double.tryParse(c.text) ?? 0, digits: 3);
    return ReportData(
      title: 'حصر أعمال السيراميك',
      fileNameParts: ['حصر', 'سيراميك'],
      inputs: [
        ReportRow('طول الغرفة', v(roomLengthController), 'متر'),
        ReportRow('عرض الغرفة', v(roomWidthController), 'متر'),
        ReportRow('طول البلاطة', v(tileLengthController), 'متر'),
        ReportRow('عرض البلاطة', v(tileWidthController), 'متر'),
        ReportRow('خصم فتحة الباب للوزرة', v(cutLengthController), 'متر'),
      ],
      results: [
        ReportRow('المساحة الكلية للسيراميك', ceramicArea.toStringAsFixed(2), 'م²'),
        ReportRow('طول الوزرة', framLength.toStringAsFixed(2), 'متر'),
        ReportRow('عدد البلاطات المطلوبة', tilesNumbers.toStringAsFixed(2), 'بلاطة'),
        ReportRow('كمية الأسمنت', cementQuantity.toStringAsFixed(2), 'شكارة'),
        ReportRow('كمية الرمل', sandQuantity.toStringAsFixed(2), 'م³'),
      ],
    );
  }

  void calculateCeramicWorkers() {
    // Validate input values
    double roomLength = double.tryParse(roomLengthController.text) ?? 0;
    double roomWidth = double.tryParse(roomWidthController.text) ?? 0;
    double tileWidth = double.tryParse(tileWidthController.text) ?? 0;
    double tileLength = double.tryParse(tileLengthController.text) ?? 0;
    double cutLength = double.tryParse(cutLengthController.text) ?? 0;

    ///ceramic
    ceramicArea = roomLength * roomWidth ;

    ///tiles
    double areaTiles = tileLength * tileWidth ;
    tilesNumbers = (ceramicArea / areaTiles);
    tilesNumbers =  (tilesNumbers *1.05).roundToDouble();
    ///cement
    cementQuantity = (0.02* ceramicArea * 7).round().toDouble();

   ///sand
    sandQuantity = (0.09* ceramicArea);

   /// cut length
    framLength = (2*(roomLength+roomWidth))-cutLength;


    setState(() {});
  }



}

