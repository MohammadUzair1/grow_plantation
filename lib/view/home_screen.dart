import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grow_plantation3/view/home_content.dart';
import 'package:grow_plantation3/view/map_screen.dart';
import 'package:grow_plantation3/view/profile_screen.dart';
import 'package:grow_plantation3/view/user_reports/user_report_screen.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      HomeContent(),
      // CampaignsScreen(),
      UserReportScreen(),
      ProfileScreen(),
    ];
    return SafeArea(
      child: Scaffold(
        floatingActionButton: Visibility(
          visible: currentIndex == 0,
          child: FloatingActionButton(
            onPressed: () {
              Get.to(() => MapScreen());
            },
            backgroundColor: Color(0xFF62825D),
            child: Icon(
              Icons.location_pin,
              color: Colors.white,
            ),
          ),
        ),
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (value) {
              currentIndex = value;
              setState(() {});
            },
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                label: 'Home',
                icon: Icon(Icons.home),
              ),
              // BottomNavigationBarItem(
              //   label: 'Campaign',
              //   icon: Icon(Icons.campaign),
              // ),
              BottomNavigationBarItem(
                label: 'Reports',
                icon: Icon(Icons.dashboard),
              ),
              BottomNavigationBarItem(
                label: 'Profile',
                icon: Icon(Icons.person),
              ),
            ]),
        body: screens[currentIndex],
      ),
    );
  }
}
