import 'package:flutter/material.dart';
import 'package:portfolio_app/models/theme_swamp.dart';
import 'package:portfolio_app/screens/about_page.dart';
import 'package:portfolio_app/screens/contact_page.dart';
import 'package:portfolio_app/screens/skills_page.dart';
import 'package:portfolio_app/screens/welcome_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp( ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: PortfolioApp(),
    ),);
}
class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
home:WelcomePage() ,
routes: {
"/about":(context) => AboutPage(),
"/skills":(context) => SkillsPage(),
"/contact":(context) => ContactPage(),


},
theme: Provider.of<ThemeProvider>(context).themeData,

    );
  }
}