import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grow_plantation3/view/camera_screen.dart';
import 'package:grow_plantation3/view/my_plants_screen.dart';
import 'package:grow_plantation3/view/view_plants_screen.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 🌿 Background Image (Same as Dashboard)
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/bg-image.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🌟 Gradient AppBar (Same as Dashboard)
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF62825D),
                    Color(0xFF1F5D15),
                  ],
                  stops: [0.5, 1.0],
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Grow Plantation",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Icon(Icons.notifications, color: Colors.white, size: 30),
                ],
              ),
            ),

            SizedBox(height: 20),

            // // 🔍 Search Bar
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 20),
            //   child: TextField(
            //     decoration: InputDecoration(
            //       filled: true,
            //       fillColor: Colors.white,
            //       hintText: "Search",
            //       hintStyle: GoogleFonts.poppins(
            //         fontSize: 18,
            //         fontWeight: FontWeight.w400,
            //         color: Colors.black54,
            //       ),
            //       contentPadding:
            //           EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            //       border: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(10),
            //         borderSide: BorderSide.none,
            //       ),
            //       suffixIcon: Padding(
            //         padding: EdgeInsets.all(12.0),
            //         child: Icon(Icons.search, color: Colors.black54),
            //       ),
            //     ),
            //   ),
            // ),

            // SizedBox(height: 30),

            // 🌱 Welcome Text
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Welcome to Grow Plantation",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height: 20),

            // 🌟 Feature Cards
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 20),
                children: [
                  buildFeatureCard(
                    "Add New Plantation",
                    "assets/images/plantpending.png",
                    onTap: () {
                      Get.to(() => CameraScreen());
                    },
                  ),
                  SizedBox(height: 20),
                  buildFeatureCard(
                    "Update Existing Entries",
                    "assets/images/totalplanted.png",
                    onTap: () {
                      Get.to(() => ViewPlantsScreen());
                    },
                  ),
                  SizedBox(height: 20),
                  buildFeatureCard(
                    "View Existing Entries",
                    "assets/images/inprogress.png",
                    onTap: () {
                      Get.to(() => MyPlantsScreen());
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 📌 Custom Feature Card Widget
  Widget buildFeatureCard(String title, String imagePath,
      {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Color(0xFF62825D), // Same green color as Dashboard
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(imagePath, width: 50, height: 50),
            SizedBox(width: 15),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
