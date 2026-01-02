import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_app/components/custom_drawer.dart';
import 'package:portfolio_app/components/custom_button.dart';


class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(
      appBar: AppBar(
        leading: Builder( // <--- Wrap the IconButton with Builder
          builder: (BuildContext appBarContext) { // <--- This context knows about the Scaffold
            return IconButton(
              onPressed: () {
               
                Scaffold.of(appBarContext).openDrawer(); // <--- Use the Builder's context here
              },
              icon: const Icon(Icons.menu),
            );
          },
        ),
        title: const Text("Portfolio App"),
      ),
      drawer:  Drawer(
      
        child: CustomDrawer()
      ),
body: Center(child: SizedBox(
  
  
  child: Column(

children: [
//Top Text
Padding(
  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
  child: Column(
  children: [
  Text("Hello I am", style: GoogleFonts.charmonman(fontSize: screenWidth* 0.07),),
  Text("SOMTOCHUKWU",style: GoogleFonts.montserrat(fontSize: screenWidth* 0.09, fontWeight:FontWeight.w700),),
  Text("A MOBILE APP DEV",style: GoogleFonts.montserrat(fontSize: screenWidth* 0.05, fontWeight:FontWeight.normal)),
  ],
  
  ),
),

//Image and Button on top of the image

Expanded(child: Stack(children: [
Center( child: Image.asset("images/Somto_cut_image_faded_final.png")),

Center(
  
  child: Center(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 10),
      child: Column(
        mainAxisAlignment:MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 20,
        children:[
        
        SizedBox(
          width: screenWidth,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: screenWidth *0.05,
            children: [
            
            CustomButton(name: "About", onTap: (){Navigator.pushNamed(context, "/about");},),
            CustomButton(name: "Skills",onTap: (){Navigator.pushNamed(context, "/skills");})
            
            ],),
        ),
      
      
      /* ElevatedButton(onPressed: (){}, child: Text("About")) */
      CustomButton(name: "Contact",onTap: (){Navigator.pushNamed(context, "/contact");})
      
      
      ] ),
    ),
  ))


] ))

],




)))



    );
    
  }
}