import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grow_plantation3/controllers/auth_controller.dart';
import 'package:grow_plantation3/view/login_view.dart';
import 'package:grow_plantation3/view/verify_otp.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  TextEditingController emailController = TextEditingController();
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
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Forgot Your Password?',
                      style: GoogleFonts.poppins(
                          fontSize: 32,
                          color: Colors.white,
                          textStyle: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    SizedBox(
                      height: 36,
                    ),
                    Text(
                      'Email Address',
                      textAlign: TextAlign.left,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 11),
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: 'Email Address',
                        labelStyle: TextStyle(
                            color: Color(
                              0xffd9d9d9,
                            ),
                            fontSize: 10),
                        hintText: 'Enter your email',
                        hintStyle: TextStyle(color: Color(0xffd9d9d9)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              BorderSide(color: Color(0xffD9D9D9), width: 1),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(height: 20),
                    GetBuilder(
                        init: AuthController(),
                        builder: (controller) {
                          return ElevatedButton(
                            onPressed: () async {
                              await controller.forgotPassword(
                                  email: emailController.text);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff3A5B22),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 15.0),
                              child: Text(
                                'Send',
                                style: GoogleFonts.poppins(
                                  textStyle:
                                      TextStyle(fontWeight: FontWeight.bold),
                                  fontSize: 13,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                        }),
                  ]),
            ),
          ),
        ),
      ),
    ));
  }
}
