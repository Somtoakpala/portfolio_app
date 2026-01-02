import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextArr extends StatelessWidget {
final String firstText;
final String secondText;

  const CustomTextArr({super.key, required this.firstText, required this.secondText});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: screenHeight*0.0001,
      
    children: [
    Text(firstText, style: GoogleFonts.montserrat(fontWeight: FontWeight.w700, color: Colors.black, fontSize: screenWidth* 0.1),),
    Text(secondText,style: GoogleFonts.montserrat(fontWeight: FontWeight.normal,color: Colors.black, fontSize: screenWidth* 0.03),)
    
    ],
    
    );
  }
}