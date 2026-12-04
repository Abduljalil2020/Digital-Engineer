import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../ceramica/ceramica.dart';
import '../plastering/plastering.dart';
import '../concrete_folder/cocrete_quantity.dart';
import '../equations/equations.dart';
import '../../shared/components/button_component.dart';
import '../about/about_us.dart';
import '../brick_quantity/brick_quantity.dart';
import '../excavation_quantity/Excavating_quan.dart';
import '../steel_quantity/steel_quan.dart';

class Splash extends StatelessWidget {
  const Splash({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(
        builder: (context, constraints)
        {
          final double screenHeight = MediaQuery.of(context).size.height;
          final double buttonHeight = screenHeight * 0.065; // 10% of screen height
          final double paddingValue = screenHeight * 0.02; // 2% of screen height
         return     Scaffold(
                  backgroundColor: const Color(0xff7A87FB),
                  body: Column(
                    children: [
                      Expanded(
                          flex: 1,
                          child: SafeArea(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [],
                            ),
                          )),
                      Expanded(
                          flex: 2,
                          child: Padding(
                            padding: EdgeInsets.all(paddingValue),
                            child: SizedBox(
                              height: double.infinity,
                              width: double.infinity,
                              child: Image(
                                image: AssetImage("assets/images/others/eng.png"),
                                fit: BoxFit.contain,
                              ),
                            ),
                          )),
                      Expanded(
                        flex: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                        text: 'حصر الحديد',
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const SteelQuantity()),
                                          );
                                        },
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 15,
                                  ),
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                          text: 'حصر الخرسانة',
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const ConcreteQuantity()),
                                            );
                                          },
                                          color: Colors.grey),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                          text: 'حصر الحفر',
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const ExcavationQuantity()),
                                            );
                                          },
                                          color: Colors.grey),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 15,
                                  ),
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                          text: 'حصر الطوب',
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const BrickQuantity()),
                                            );
                                          },
                                          color: Colors.grey),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                          text: 'حصر السيراميك',
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      CeramicCalculator()),
                                            );
                                          },
                                          color: Colors.grey),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 15,
                                  ),
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                        text: 'حصر المحارة',
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    Plaster()),
                                          );
                                        },
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                          text: 'عن البرنامج',
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const About()
                                              ),
                                            );
                                          },
                                          color: Colors.grey),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 15,
                                  ),
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                        text: 'المعادلات',
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const Equations()),
                                          );
                                        },
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: buttonHeight,
                                      child: OctagonButton(
                                          text: 'شرح البرنامج',
                                          onPressed: () {
                                            launchUrl(Uri.parse("https://youtube.com/@user-db1ui9cx3q?si=UJN6Pl5Q7LwIy5cz"), mode: LaunchMode.externalApplication);
                                          },
                                          color: Colors.grey
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ));
            });
  }
}
