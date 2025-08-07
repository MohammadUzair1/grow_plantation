import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grow_plantation3/controllers/auth_controller.dart';
import 'package:grow_plantation3/reusables/custom_button.dart';
import 'package:grow_plantation3/view/login_view.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();

  AuthController controller = Get.put(AuthController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((t) {
      firstNameController.text = controller.myUser.value!.firstName;
      lastNameController.text = controller.myUser.value!.lastName;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double containerWidth = 400 / 430 * Get.width;
    double containerHeight = 455 / 932 * Get.height;

    return SafeArea(
      child: GetBuilder(
          init: AuthController(),
          builder: (controller) {
            return Scaffold(
              resizeToAvoidBottomInset: false,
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
                        'Profile',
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
                            _buildLabel('First Name'),
                            const SizedBox(height: 10),

                            _buildTextField(
                                firstNameController, 'first name', false),
                            const SizedBox(height: 20),
                            // Password Input
                            _buildLabel('Last Name'),
                            const SizedBox(height: 10),

                            _buildTextField(
                                lastNameController, 'last name', false),
                            const SizedBox(height: 10),
                            // Links (Signup & Forgot Password)

                            const SizedBox(height: 20),
                            // Login Button
                            CustomButton(
                                text: 'Update',
                                onTap: () async {
                                  if (firstNameController.text.isNotEmpty &&
                                      lastNameController.text.isNotEmpty) {
                                    controller.updateUser(
                                        firstName: firstNameController.text,
                                        lastName: lastNameController.text);
                                  }
                                }),

                            const Spacer(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: CustomButton(
                          text: 'Logout',
                          onTap: () {
                            FirebaseAuth.instance.signOut().then((value) {
                              Get.offAll(LoginView());
                            }).catchError((error) {
                              Get.snackbar('Error', error.toString(),
                                  snackPosition: SnackPosition.BOTTOM);
                            });
                          })),

                  Visibility(
                    visible: controller.isLoading.value,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                ],
              ),
            );
          }),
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
}
