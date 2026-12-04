import 'package:flutter/cupertino.dart';

class Hole {
  String type;
  double width = 0;
  double height = 0;
  final TextEditingController widthController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  Hole({required this.type});
}
