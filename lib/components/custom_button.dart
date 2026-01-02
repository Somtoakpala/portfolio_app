import 'package:flutter/material.dart';
import 'package:portfolio_app/models/theme_swamp.dart';
import 'package:provider/provider.dart';

class CustomButton extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  const CustomButton({super.key, required this.name, required this.onTap});


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<ThemeProvider>(context).themeData;
    return GestureDetector(
      onTap:  onTap,

      child: Container(
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: themeProvider.primaryColor,
      border: Border.all(width: 1.5, color: themeProvider.secondaryHeaderColor)
      
      ),
      width: screenWidth*0.3,
      height: 45,
      child: Center(child: Text(name, style: TextStyle(color: Colors.white),
      
      
        )  )),
    );
  }
}