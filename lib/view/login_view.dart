import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grow_plantation3/controllers/auth_controller.dart';
import 'forget_password.dart';
import 'sign_up_view.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final AuthController authController =
      Get.put(AuthController()); // ✅ Ensure AuthController is initialized
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double containerWidth = 400 / 430 * Get.width;
    double containerHeight = 455 / 932 * Get.height;

    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            // Background Image
            Container(
              width: Get.width,
              height: Get.height,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/bg-image.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Title
            Positioned(
              top: Get.height * 0.10,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'Welcome Back!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            // Login Form Container
            Center(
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
                      const Spacer(),
                      // Email Input
                      _buildLabel('Email Address'), const SizedBox(height: 10),

                      _buildTextField(
                          emailController, 'Enter your email', false),
                      const SizedBox(height: 20),
                      // Password Input
                      _buildLabel('Password'),
                      const SizedBox(height: 10),

                      _buildTextField(
                          passwordController, 'Enter your password', true),
                      const SizedBox(height: 10),
                      // Links (Signup & Forgot Password)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () => Get.to(SignupView()),
                            child: Text(
                              'Don’t Have An Account? Sign Up',
                              style: GoogleFonts.poppins(
                                  fontSize: 10, color: const Color(0xff0C2A92)),
                            ),
                          ),
                          const SizedBox(width: 40),
                          GestureDetector(
                            onTap: () => Get.to(ForgetPassword()),
                            child: Text(
                              'Forgot password',
                              style: GoogleFonts.poppins(
                                  fontSize: 10, color: const Color(0xff0C2A92)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Login Button
                      Obx(() => authController.isLoading.value
                          ? const Center(
                              child: CircularProgressIndicator(
                                  color: Colors.white))
                          : _buildLoginButton()),
                      const Spacer(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Widgets
  Widget _buildLabel(String text) {
    return Text(
      text,
      textAlign: TextAlign.left,
      style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String hintText, bool obscure) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: hintText,
        labelStyle: const TextStyle(color: Color(0xffd9d9d9), fontSize: 10),
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xffd9d9d9)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xffD9D9D9), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xffD9D9D9), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xffD9D9D9), width: 1),
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    return ElevatedButton(
      onPressed: () async {
        if (emailController.text.trim().isNotEmpty &&
            passwordController.text.trim().isNotEmpty) {
          await authController.loginUser(
              email: emailController.text.trim(),
              password: passwordController.text.trim());
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff3A5B22),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15.0),
        child: Text(
          'Login',
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            fontSize: 13,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
