import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grow_plantation3/controllers/auth_controller.dart';
import 'package:grow_plantation3/view/login_view.dart';

class SignupView extends StatelessWidget {
  SignupView({super.key});

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double containerWidth = 343 / 430 * Get.width;
    double containerHeight = 455 / 932 * Get.height;

    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Container(
                width: Get.width,
                height: Get.height,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/bg-image.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Positioned(
              top: Get.height * 0.10,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'Get Started Now!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Positioned(
              top: Get.height * 0.16,
              right: Get.width * 0.13,
              left: Get.width * 0.13,
              bottom: Get.height * 0.05,
              child: Container(
                width: containerWidth,
                height: containerHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF2D5527).withOpacity(0.88),
                      Color(0xFF55A149).withOpacity(1.0),
                      Color(0xFF539D47).withOpacity(1.0),
                      Color(0xFF63BB55).withOpacity(0.64),
                    ],
                    stops: [0.0, 0.5, 0.75, 1.0],
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // const Spacer(),
                        buildTextField('First Name', 'Enter Your Name',
                            firstNameController),
                        const SizedBox(height: 20),
                        buildTextField(
                            'Last Name', 'Enter Your Name', lastNameController),
                        const SizedBox(height: 20),
                        buildTextField('Email Address', 'Enter your email',
                            emailController),
                        const SizedBox(height: 20),
                        buildTextField('Password', 'Enter your Password',
                            passwordController,
                            isPassword: true),
                        const SizedBox(height: 10),
                        GetBuilder<AuthController>(
                          init: AuthController(),
                          builder: (controller) {
                            return Row(
                              children: [
                                Checkbox(
                                  value: controller.isChecked,
                                  onChanged: controller.toggleCheckbox,
                                  activeColor: const Color(0xff3A5B22),
                                ),
                                Text(
                                  'Agree to Terms and Conditions',
                                  style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    color: const Color(0xff0C2A92),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        GetBuilder<AuthController>(
                          init: AuthController(),
                          builder: (authController) {
                            return authController.isLoading.value
                                ? const Center(
                                    child: CircularProgressIndicator(
                                        color: Colors.white))
                                : ElevatedButton(
                                    onPressed: () async {
                                      log("🟢 Sign-up button clicked!");
                                      await authController.createUser(
                                        firstname:
                                            firstNameController.text.trim(),
                                        lastname:
                                            lastNameController.text.trim(),
                                        email: emailController.text.trim(),
                                        password:
                                            passwordController.text.trim(),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xff3A5B22),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 15.0),
                                      child: Text(
                                        'Sign Up',
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                              fontWeight: FontWeight.bold),
                                          fontSize: 13,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  );
                          },
                        ),
                        // const Spacer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(
      String label, String hint, TextEditingController controller,
      {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 11),
        TextField(
          controller: controller,
          obscureText: isPassword,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(
              color: Color(0xffd9d9d9),
              fontSize: 10,
            ),
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xffd9d9d9)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xffD9D9D9), width: 1),
            ),
          ),
        ),
      ],
    );
  }
}
