
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget defaultButton({
  double width = double.infinity,
  Color background = Colors.grey,
  bool isUpperCase = true,
  double radius = 3.0,
  required Function? function,
  required String text,
}) =>
    Container(
      width: width,
      height: 50.0,
      child: MaterialButton(
        onPressed: () {
          function!();
        },
        child: Text(
          isUpperCase ? text.toUpperCase() : text,
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 16,
            color:
                //Color(0xff1279D9)
                Colors.black87,
          ),
        ),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          radius,
        ),
        color: //Color(0xFFbac5eb),
            const Color(0xFFceccd6),
        //background,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            spreadRadius: 4,
            blurRadius: 10,
            offset: const Offset(0, 3),
          )
        ],
        //Gradient
        gradient: const LinearGradient(
          colors: [
            Color.fromRGBO(252, 249, 249, 0.9686274509803922),
            Color.fromRGBO(206, 205, 204, 1.0),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    );

/////////////////////////////////////////////////////////////////////////

// ignore: non_constant_identifier_names
Widget ConcreteDropdownButton({
  // ignore: non_constant_identifier_names
  Color? DropdownColor,
  // ignore: non_constant_identifier_names
  Color? Containing_color,
  String? hint,
  double? width,
  double? height,
  // ignore: non_constant_identifier_names
  String? menue_titles_store,
  required List<String> items,
  Function? onChange,
  Function? onTap,
}) =>
    Container(
      decoration: const ShapeDecoration(
        color: Color(0xFFffb703), //(0xff7A87FB),
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.0, style: BorderStyle.solid),
          borderRadius: BorderRadius.all(Radius.circular(50.0)),
        ),
      ),
      width: width,
      height: height,
      child: DropdownButton<String>(
        underline: Container(),
        icon: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(
            Icons.arrow_downward,
            // textDirection: TextDirection.ltr,
            color: Colors.black,
          ),
        ),
        dropdownColor:
            DropdownColor ?? const Color(0xff7A87FB),
        focusColor:
            Containing_color ?? const Color(0xff7A87FB),
        isExpanded: true,
        itemHeight: 50,
        borderRadius: BorderRadius.circular(10),
        hint: Center(
          child: Text(
            hint ?? 'اختر نوع العنصر الخرساني',
            style: const TextStyle(fontSize: 16, color: Colors.black,fontFamily: 'IBMPlexSansArabic'),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        items: items.map((String title) {
          return DropdownMenuItem<String>(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(title,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1,
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
            ),
            value: title,
          );
        }).toList(),
        onChanged: (s) {
          onChange!(s);
        },
        value: menue_titles_store,
      ),
    );

/////////////////////////////////////////////////////////////////////////

Widget defaultFormField({
  required TextEditingController controller,
  required TextInputType type,
  Function? onSubmit,
  Function? onChange,
  Function? onTap,
  bool isPassword = false,
  required String label,
  IconData? prefix,
  IconData? suffix,
  Function? suffixPressed,
  bool isClickable = true,
}) =>
    TextFormField(
      textAlign: TextAlign.center,
      style: const TextStyle(
          fontSize: 16 ,
          height: 1 ,
          color: Colors.black,fontFamily: 'IBMPlexSansArabic'
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      controller: controller,
      enabled: isClickable,
      onChanged: (s) {
        onChange!(s);
      },
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(4),
        hintStyle: const TextStyle(
          color: Colors.indigoAccent,
        ),
        hintMaxLines: 5,
        labelText: (label),
        labelStyle: GoogleFonts.ibmPlexSansArabic(fontSize: 12),
        prefixIcon: Icon(
          prefix,
        ),
        suffixIcon: suffix != null
            ? IconButton(
                onPressed: () {
                  suffixPressed!();
                },
                icon: Icon(
                  suffix,
                ),
              )
            : null,
        border: const OutlineInputBorder(),
      ),
    );

///////////////////////////////////////////////////////////////////////

Widget resultButton({
  double width = double.infinity,
  Color? background,
  bool isUpperCase = true,
  double radius = 3.0,
  required Function? function,
  required String text,
}) =>
    Container(
      width: width,
      height: 50.0,
      child: MaterialButton(
        onPressed: () {
          function!();
        },
        child: Text(
          isUpperCase ? text.toUpperCase() : text,
          style: GoogleFonts.arsenal(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold).copyWith(fontFamilyFallback: const ['IBMPlexSansArabic']),
        ),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          radius,
        ),
        color: background,
      ),
    );
/////////////  ///////////////  ////////////////////  ///////////  //////////////

Widget resultTextContainer({
  required String output,
  double? height,
}) =>
    Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
          child: Text(
            output,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xff7A87FB)),
          ),
          height: height ?? double.infinity,
          alignment: Alignment.center),
    );
////////////////////////////////////////////////////////////////////
// ignore: non_constant_identifier_names
Widget resultTextContainer_scroll({
  required String output,
  double? height,
}) =>
    Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xff7A87FB),
              style: BorderStyle.solid,
              width: 1.0,
            ),
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8.0),
          ),
          height: height ?? 40,
          alignment: Alignment.center,
          child: Text(
            output,
            maxLines: 3,
            textDirection: TextDirection.rtl,
            style: GoogleFonts.ibmPlexSansArabic(fontSize: 12),
          )),
    );

/////////////////////////////////////////////////////////Cement Content Down Button//////


class OctagonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(size.width * 0.15, 0);
    path.lineTo(size.width * 0.85, 0);
    path.lineTo(size.width, size.height * 0.15);
    path.lineTo(size.width, size.height * 0.85);
    path.lineTo(size.width * 0.85, size.height);
    path.lineTo(size.width * 0.15, size.height);
    path.lineTo(0, size.height * 0.85);
    path.lineTo(0, size.height * 0.15);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

class OctagonButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;

  OctagonButton({
    required this.text,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8.0),
        child: ClipPath(
          clipper: OctagonClipper(),
          child: Container(
            height: 50.0,
            width: 150.0,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: const Color(0xFFceccd6),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.2),
                  spreadRadius: 4,
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                )
              ],
              gradient: const LinearGradient(
                colors: [
                  Color.fromRGBO(252, 249, 249, 0.9686274509803922),
                  Color.fromRGBO(206, 205, 204, 1.0),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: Center(
              child: Text(
                text,
                style: GoogleFonts.ibmPlexSansArabic(
                  fontSize: 16,
                  color:
                  //Color(0xff1279D9)
                  Colors.black87,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
//////////////
class OctagonButton2 extends StatelessWidget {
  final double width ;
  // Color? background;
  // bool isUpperCase = true;
  final String text;
  final Color color;
  final VoidCallback onPressed;

  OctagonButton2({
    required this.text,
    required this.color,
    required this.onPressed, required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      // color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8.0),
        child: ClipPath(
          clipper: OctagonClipper(),
          child: Container(
            height: 50.0,
            width: width??double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color:color??  Color(0xFFE6A500),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.2),
                  spreadRadius: 4,
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                )
              ],
              // gradient: const LinearGradient(
              //   colors: [
              //     Color.fromRGBO(245, 205, 45, 1.0),
              //     Color.fromRGBO(248, 199, 5, 1.0),
              //   ],
              //   begin: Alignment.centerLeft,
              //   end: Alignment.centerRight,
              // ),
            ),
            child: Center(
              child: Text(
                 text.toUpperCase() ,
                style: GoogleFonts.arsenal(
                    color: Colors.black, fontSize: 20, ).copyWith(fontFamilyFallback: const ['IBMPlexSansArabic']),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////


