import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_app/components/custom_skills.dart';
import 'package:portfolio_app/components/custom_text_arr.dart';
import 'package:iconify_design_flutter/iconify_design_flutter.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Image.asset("images/Somto_cut_image_faded_final.png"),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: screenHeight*0.02,
                    children: [
                      Column(
                        children: [
                          Text(
                            "Somtochukwu",
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w700,
                              fontSize: 38,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "is skilled on:",
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.normal,
                              fontSize: 24,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                  
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFF97B9D8),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            topRight: Radius.circular(40),
                          ),
                        ),
                  
                        height: screenHeight*0.4,
                        child: Column(
                          spacing: screenHeight*0.008,
                          children: [
                            SizedBox(
                              height: screenHeight*0.1,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: 20,
                                children: [
                                  CustomTextArr(
                                    firstText: "50+",
                                    secondText: "Projects",
                                  ),
                                  CustomTextArr(
                                    firstText: "10+",
                                    secondText: "Companies",
                                  ),
                                  CustomTextArr(
                                    firstText: "5+",
                                    secondText: "Languages",
                                  ),
                                  
                                ],
                              ),
                            ),
                            
                            Expanded(
                              child: GridView.count(
                                crossAxisCount: 3,
                                padding: EdgeInsets.only(
                                  bottom: screenHeight*0.01,
                                  
                                  left: screenWidth*0.15,
                                  right: screenWidth*0.15,
                                ),
                                mainAxisSpacing: 5,
                                crossAxisSpacing: 5,
                                children: [
                                  CustomSkills(icon:IconifyIcon(icon: "carbon:application-mobile", size: screenWidth*0.08,), title: "Mobile App Dev",),
                                  CustomSkills(icon:IconifyIcon(icon: "icon-park-outline:adobe-photoshop", size: screenWidth*0.08,), title: "Photoshop",),
                                  CustomSkills(icon:IconifyIcon(icon: "carbon:iot-platform", size: screenWidth*0.08,), title: "IOT",),
                                  CustomSkills(icon:IconifyIcon(icon: "carbon:application-mobile", size: screenWidth*0.08,), title: "Mobile App Dev",),
                                  CustomSkills(icon:IconifyIcon(icon: "icon-park-outline:adobe-photoshop", size: screenWidth*0.08,), title: "Photoshop",),
                                  CustomSkills(icon:IconifyIcon(icon: "carbon:iot-platform", size: screenWidth*0.08,), title: "IOT",),
                                  
                                ],
                                                
                                
                              ),
                            ),
                          ],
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
    );
  }
}
