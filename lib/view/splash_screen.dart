import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grow_plantation3/controllers/auth_controller.dart';
import 'package:grow_plantation3/view/admin/admin_dashboard_screen.dart';
import 'package:grow_plantation3/view/home_screen.dart';
import 'package:grow_plantation3/view/login_view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthController authController = Get.put(AuthController());
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      FirebaseAuth.instance.authStateChanges().listen((user) {
        if (user == null) {
          Get.offAll(() => LoginView());
        } else {
          if (authController.myUser.value?.role == 'admin') {
            Get.offAll(() => AdminDashboard());
          } else {
            Get.offAll(() => HomePage());
          }
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    double containerWidth =
        343 / 430 * Get.width; // Scale width relative to screen width
    double containerHeight =
        455 / 932 * Get.height; // Scale height relative to screen height

    return SafeArea(
      child: Scaffold(
        body: Container(
          width: Get.width,
          height: Get.height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/bg-image.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            // Ensures the container is centered properly
            child: Container(
              width: containerWidth,
              height: containerHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF2D5527).withOpacity(0.88),
                    const Color(0xFF55A149).withOpacity(1.0),
                    const Color(0xFF539D47).withOpacity(1.0),
                    const Color(0xFF63BB55).withOpacity(0.64),
                  ],
                  stops: const [0.0, 0.5, 0.75, 1.0],
                ),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/logo.png', // Ensure this file exists
                  width: containerWidth * 0.5, // Scales logo size
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
