import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconify_design_flutter/iconify_design_flutter.dart';

class CustomContactDetails extends StatelessWidget {
  final IconifyIcon icon;
  final String detail;
  const CustomContactDetails({super.key, required this.icon, required this.detail});

  @override
  Widget build(BuildContext context) {
     final screenWidth = MediaQuery.of(context).size.width;
    
    return Row(
      spacing: screenWidth*0.01,
children: [
  icon,
  SelectableText(detail, style: GoogleFonts.montserrat(color: Colors.black, fontSize: screenWidth*0.033),)


],


    );
  }
}