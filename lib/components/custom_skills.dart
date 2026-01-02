
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconify_design_flutter/iconify_design_flutter.dart';




class CustomSkills extends StatelessWidget {
  final IconifyIcon icon;
  final String title;
  const CustomSkills({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
   
    return Container(
decoration: BoxDecoration(
color: Color(0xFFD9D9D9),
borderRadius: BorderRadius.circular(10)

),

width: screenWidth*0.04,
height: screenWidth*0.04,
child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
children: [
icon,
Text(title, textAlign: TextAlign.center, style: GoogleFonts.montserrat(color: Color(0xFF000000), fontSize: screenWidth*0.035),),


],

),
    );
  }
}