import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconify_design_flutter/iconify_design_flutter.dart';
import 'package:portfolio_app/components/custom_contact_details.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment
                        .start, //column for the name and skill
                              mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Contact Details of",
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.normal,
                          fontSize: screenWidth* 0.06,
                        ),
                      ),
                      Text(
                        "Somtochukwu",
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w700,
                          fontSize: screenWidth* 0.1,
                        ),
                      ),
                    ],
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
                      width: screenWidth*0.8,
                      height: screenHeight,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: screenWidth*0.04,
                        ),
                        child: Column(
                          spacing: 20,
                          children: [
                            CustomContactDetails(
                              icon: IconifyIcon(icon: "mdi:location", size: screenWidth*0.06,),
                              detail: "52b IWEKA ESTATE, DELTA STATE",
                            ),
                            CustomContactDetails(
                              icon: IconifyIcon(icon: "ic:outline-email", size: screenWidth*0.06),
                              detail: "akpalasomto@gmail.com",
                            ),
                            CustomContactDetails(
                              icon: IconifyIcon(icon: "mdi:linkedin", size: screenWidth*0.06),
                              detail: "akp-som@linkedin.com",
                            ),
                            CustomContactDetails(
                              icon: IconifyIcon(icon: "ic:baseline-tiktok", size: screenWidth*0.06),
                              detail: "@AKPALASOMTOCHUKWU",
                            ),
                            CustomContactDetails(
                              icon: IconifyIcon(icon: "ic:outline-phone", size: screenWidth*0.06),
                              detail: "09031798576",
                            ),
                          ],
                        ),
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
                width: 270,
                height: 500,
                child: ClipRRect(
                  child: Image.asset(
                    "images/Somto_cut_image_faded_final2.png",
                    fit: BoxFit.cover,
                    alignment: Alignment(-0.95, -30),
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
