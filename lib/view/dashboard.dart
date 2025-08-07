import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

// 🌿 Extracted Dashboard UI as a separate widget
class DashboardScreenContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double horizontalPadding = 39 / 430 * Get.width;
    double containerWidth = 298 / 430 * Get.width;
    double containerHeight = 169 / 932 * Get.height;

    return Stack(
      children: [
        // Background Image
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
          children: [
            // Gradient AppBar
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
              child: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                actions: [
                  buildIcon('assets/images/notification.png', () {}),
                  buildIcon('assets/images/settings.png', () {}),
                  buildIcon('assets/images/profile1.png', () {}),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'Search',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset('assets/images/search.png'),
                  ),
                ),
              ),
            ),

            SizedBox(height: 50),

            // Three Responsive Containers
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                children: [
                  buildContainer('assets/images/totalplanted.png',
                      'Total Planted', containerWidth, containerHeight),
                  SizedBox(height: 20),
                  buildContainer('assets/images/inprogress.png', 'In Progress',
                      containerWidth, containerHeight),
                  SizedBox(height: 20),
                  buildContainer('assets/images/plantpending.png',
                      'Plant Pending', containerWidth, containerHeight),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// 🔹 Icon Widget for AppBar
Widget buildIcon(String assetPath, VoidCallback onTap) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: GestureDetector(
      onTap: onTap,
      child: Image.asset(assetPath, width: 30, height: 30, fit: BoxFit.contain),
    ),
  );
}

// 🔹 Custom Container Widget
Widget buildContainer(
    String iconPath, String text, double width, double height) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: const Color(0xFF62825D),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(iconPath, width: 50, height: 50, fit: BoxFit.contain),
        SizedBox(height: 8),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: Colors.white,
          ),
        ),
      ],
    ),
  );
}
