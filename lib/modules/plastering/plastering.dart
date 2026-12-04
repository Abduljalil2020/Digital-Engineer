import '../../shared/pdf/export_pdf_button.dart';
import '../../shared/pdf/report_pdf.dart';
import '../../shared/ads/ads.dart';
import 'package:digital/models/holes_model.dart';
import 'package:digital/shared/components/button_component.dart';
import 'package:flutter/material.dart';


class Plaster extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Add the code to handle the back button press
            Navigator.pop(context);
          },
        ),
          backgroundColor: const Color(0xff7A87FB),
          title: const Text(
            'حصر اعمال المحارة',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          centerTitle: true,
        ),
        body: PlasteringCalculator(),
      ),
    );
  }
}

class PlasteringCalculator extends StatefulWidget {
  @override
  _PlasteringCalculatorState createState() => _PlasteringCalculatorState();
}

class _PlasteringCalculatorState extends State<PlasteringCalculator> {
  // Room Dimensions
  final roomLengthController = TextEditingController();
  final roomWidthController = TextEditingController();
  final roomHeightController = TextEditingController();

  // Holes Section
  List<Hole> holes = [];

  // Plastering Thickness Section
  final wallPlasteringThicknessController =
  TextEditingController(text: '0.025');
  final surfacePlasteringThicknessController =
  TextEditingController(text: '0.015');

  // Results
  double surfacePlasteringArea = 0;
  double wallsPlasteringArea = 0;
  double totalWallAndSurfacePlasteringArea = 0;
  double cementForAll = 0;
  double cementForFirst = 0;
  double cementForRestWalls = 0;
  double cementForSurface=0;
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
                                    'assets/images/plast/plast1.jpg'),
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
                                controller: roomHeightController,
                                label: 'الإرتفاع/متر',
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
                          controller: wallPlasteringThicknessController,
                          label: 'سمك محارة الحوائط',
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
                          controller: surfacePlasteringThicknessController,
                          label: 'سمك محارة السقف',
                          prefix: Icons.height,
                          type: TextInputType.number,
                          onChange: (value) {
                            // cubit.footNumber =
                            //     (num.tryParse(value) ?? 0);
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
            OctagonButton2(
              width: 250,
              onPressed: () {
                addHoleDialog();
              },
              color: Color(0xFFffcc99),
              // const Color(0xff9a9fee),
              text: 'خصم فتحات',
            ),
            SizedBox(height: 20),
            for (var index = 0; index < holes.length; index++)
              Column(
                children: [
                  Text('نوع الفتحة ${holes[index].type}'),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: defaultFormField(
                          controller: holes[index].widthController,
                          type: TextInputType.numberWithOptions(decimal: true),
                          label: 'عرض الفتحة',
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: defaultFormField(
                          controller: holes[index].heightController,
                          type: TextInputType.numberWithOptions(decimal: true),
                          label: 'ارتفاع الفتحة',
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      removeHole(index);
                    },
                    child: Text('حذف الفتحة'),
                  ),
                  SizedBox(height: 20),
                ],
              ),

            // Calculate Button and Results Section
            OctagonButton2(
              onPressed: () {
                calculatePlasteringWorkers();
                AdsManager.instance.onCalculatePressed();
//    double? res =double.tryParse(wallPlasteringThicknessController.text);
//                 // if (res != null) {
//                 //   print(res - 0.005);
//                 // } else {
//                 //   // Handle the case where res is null
//                 //   print("res is null");
//                 // }
// print(cementForRestWalls.toStringAsFixed(2));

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
                          output: totalWallAndSurfacePlasteringArea.toStringAsFixed(2),
                        ),
                      ),
                      Expanded(
                        child: resultTextContainer_scroll(
                            output: 'المساحة الكلية للمحارة/م2'),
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
                          output: cementForAll.toStringAsFixed(2),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            resultTextContainer_scroll(
                                output: 'كمية الاسمنت للمحارة/شيكارة',

                            ),
                          ],
                        ),
                      )
                    ],
                  ),

                  OctagonButton2(
                    onPressed: () {
                      setState(() {
                        showDetails = !showDetails;
                      });
                    },color: const Color(0xFFffcc99),width: 250,
                    text: (showDetails ? 'إخفاء التفاصيل' : 'عرض تفاصيل اكثر'),
                  ),
                  Visibility(
                    visible: showDetails,
                    child: Column(
                      children: [
                        // Your detailed results content here
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: wallsPlasteringArea.toStringAsFixed(2),
                              ),
                            ),
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: 'مساحة محارةالحوائط/م2',
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: surfacePlasteringArea.toStringAsFixed(2),
                              ),
                            ),
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: 'مساحة محارة السقف/م2',
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: cementForFirst.toStringAsFixed(2),
                              ),
                            ),
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: 'كمية الاسمنت للطرطشة/م2',
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: cementForRestWalls.toStringAsFixed(2),
                              ),
                            ),
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: 'كمية الاسمنت للحوائط/م2',
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: cementForSurface.toStringAsFixed(2),
                              ),
                            ),
                            Expanded(
                              child: resultTextContainer_scroll(
                                output: 'كمية الاسمنت للسقف /م2',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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

  void addHoleDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Container(
            color: Color(0xe8ffffff) ,
            padding: EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                OctagonButton2(
                  onPressed: () {
                    Navigator.of(context).pop();
                    showHoleDimensionsDialog('شباك');
                  },
                  color:Color(0xFFffcc99) ,
                  width: 150,
                  text: ('اضافة شباك'),
                ),
                SizedBox(height: 20),
                OctagonButton2(
                  onPressed: () {
                    Navigator.of(context).pop();
                    showHoleDimensionsDialog('باب');
                  },
                  color:Color(0xFFffcc99) ,
                  width: 150, text: ('اضافة باب'),
                  ),
                  // text : ('اضافة باب'),

              ],
            ),
          ),
        );
      },
    );
  }

  void showHoleDimensionsDialog(String holeType) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        Hole newHole = Hole(type: holeType);
        holes.add(newHole);

        return AlertDialog(
          title: Text('اضافة $holeType ابعاد'),
          content: Column(
            children: [
              defaultFormField(
                controller: newHole.widthController,
                type: TextInputType.numberWithOptions(decimal: true),
                label: 'عرض',
              ),
              SizedBox(height: 10,),
              defaultFormField(
                controller: newHole.heightController,
                type: TextInputType.numberWithOptions(decimal: true),
                label: 'ارتفاع',
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff7A87FB)),

                onPressed: () {
                  Navigator.of(context).pop();
                  setState(() {});
                },
                child: Text('اضافة $holeType'),

              ),
            ],
          ),
        );
      },
    );
  }

  void removeHole(int index) {
    setState(() {
      holes.removeAt(index);
    });
  }

  // محتوى ملف الـ PDF
  ReportData _reportData() {
    String v(TextEditingController c) =>
        fmtNum(double.tryParse(c.text) ?? 0, digits: 3);
    return ReportData(
      title: 'حصر أعمال المحارة',
      fileNameParts: ['حصر', 'محارة'],
      inputs: [
        ReportRow('طول الغرفة', v(roomLengthController), 'متر'),
        ReportRow('عرض الغرفة', v(roomWidthController), 'متر'),
        ReportRow('ارتفاع الغرفة', v(roomHeightController), 'متر'),
        ReportRow('سمك محارة الحوائط', v(wallPlasteringThicknessController), 'متر'),
        ReportRow('سمك محارة السقف', v(surfacePlasteringThicknessController), 'متر'),
        for (var i = 0; i < holes.length; i++) ...[
          ReportRow('فتحة ${i + 1} (${holes[i].type}) - العرض',
              v(holes[i].widthController), 'متر'),
          ReportRow('فتحة ${i + 1} (${holes[i].type}) - الارتفاع',
              v(holes[i].heightController), 'متر'),
        ],
      ],
      results: [
        ReportRow('المساحة الكلية للمحارة',
            totalWallAndSurfacePlasteringArea.toStringAsFixed(2), 'م²'),
        ReportRow('مساحة محارة الحوائط', wallsPlasteringArea.toStringAsFixed(2), 'م²'),
        ReportRow('مساحة محارة السقف', surfacePlasteringArea.toStringAsFixed(2), 'م²'),
        ReportRow('أسمنت المحارة (إجمالي)', cementForAll.toStringAsFixed(2), 'شكارة'),
        ReportRow('أسمنت الطرطشة', cementForFirst.toStringAsFixed(2), 'شكارة'),
        ReportRow('أسمنت بطانة الحوائط', cementForRestWalls.toStringAsFixed(2), 'شكارة'),
        ReportRow('أسمنت بطانة السقف', cementForSurface.toStringAsFixed(2), 'شكارة'),
      ],
    );
  }

  void calculatePlasteringWorkers() {
    // Validate input values
    double roomLength = double.tryParse(roomLengthController.text) ?? 0;
    double roomWidth = double.tryParse(roomWidthController.text) ?? 0;
    double roomHeight = double.tryParse(roomHeightController.text) ?? 0;

    double wallPlasteringThickness =
        double.tryParse(wallPlasteringThicknessController.text) ?? 0;

        // double.tryParse(surfacePlasteringThicknessController.text) ?? 0;
    double surfacePlasteringThickness =
            double.tryParse(surfacePlasteringThicknessController.text) ?? 0;

    // Calculate total area to be plastered for each section
    double wallArea = 2 * ((roomHeight * roomWidth) + (roomHeight * roomLength));
    double holesArea = 0;
    for (var hole in holes) {
      double holeWidth = double.tryParse(hole.widthController.text) ?? 0;
      double holeHeight = double.tryParse(hole.heightController.text) ?? 0;
      holesArea += holeWidth * holeHeight;
    }

    // Calculate total area to be plastered in the room after deducting holes area
    double totalWallArea = wallArea - holesArea;

    // Calculate surface plastering area and walls plastering area
    surfacePlasteringArea = roomLength * roomWidth;
    double allPlasteringArea = totalWallArea + surfacePlasteringArea;

    wallsPlasteringArea = totalWallArea;
    totalWallAndSurfacePlasteringArea = allPlasteringArea;
    double allCementQuantity= 0.025*allPlasteringArea* 450/50;
    cementForAll = allCementQuantity.roundToDouble();

    double cementQuantityforFirstLevel = 0.005 * allPlasteringArea * 450/50;
    double cementForWalls =((wallPlasteringThickness-0.005) * totalWallArea * 350)/50;
    double cementForSurfaces =((surfacePlasteringThickness-0.005) * surfacePlasteringArea * 350)/50;


    cementForFirst = cementQuantityforFirstLevel;
    cementForRestWalls= cementForWalls;
    cementForSurface = cementForSurfaces;
    // Display or use the results as needed
    setState(() {});
  }
}

