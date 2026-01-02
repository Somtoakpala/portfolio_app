import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
    

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: screenHeight * 0.02,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment
                          .start, //column for the name and skill

                      children: [
                        Text(
                          "About",
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.normal,
                            fontSize: screenWidth * 0.06,
                          ),
                        ),
                        Text(
                          "Somtochukwu",
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w700,
                            fontSize: screenWidth * 0.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFF97B9D8),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                        ),
                      ),
                      width: screenWidth * 0.8,
                      height: screenHeight,
                      child: SingleChildScrollView(
                        padding: EdgeInsets.only(bottom: screenWidth*0.5),
                        child: 
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: screenHeight*0.03,
                              horizontal: screenWidth*0.08,
                            ),
                            child: Text(
                              "I am an Electrical and Electronics Engineering graduate with hands-on experience in software development, solar technology, and system design. Passionate about innovation and continuous learning, I combine technical expertise in Java, PHP (Laravel), and IoT systems with strong teamwork and problem-solving skills to bring impactful projects to life.",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.montserrat(
                                fontSize: screenHeight * 0.021,
                                color: Colors.black,
                              ),
                            ),
                          ),

                          /*   Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(top:380.0, left: 12),
                              child: Column(
                               
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: screenHeight*0.001,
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
                          ), */
                        
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Align(
              alignment: Alignment.bottomRight,
              child: SizedBox(
                /* decoration: BoxDecoration(color: Colors.amber), */
                width: screenWidth * 0.5,
                height: screenHeight * 0.55,
                child: ClipRRect(
                  child: Image.asset(
                    "images/Somto_cut_image_faded_final2.png",
                    fit: BoxFit.cover,
                    alignment: Alignment(-1, -30),
                    width: 200,
                    height: 700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
