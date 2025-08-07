import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grow_plantation3/view/login_view.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    double containerWidth = 343 / 430 * Get.width; // Responsive width
    double containerHeight = 455 / 932 * Get.height; // Responsive height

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
                      'Change Password',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 36),

                    /// New Password Field
                    Text(
                      'New Password',
                      textAlign: TextAlign.left,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 11),
                    TextField(
                      obscureText: true, // Hides the password
                      decoration: InputDecoration(
                        labelText: 'New Password',
                        labelStyle: const TextStyle(
                          color: Color(0xffd9d9d9),
                          fontSize: 10,
                        ),
                        hintText: 'Enter your new password',
                        hintStyle: const TextStyle(color: Color(0xffd9d9d9)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color(0xffD9D9D9),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// Confirm Password Field
                    Text(
                      'Confirm Password',
                      textAlign: TextAlign.left,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 11),
                    TextField(
                      obscureText: true, // Hides the password
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
                        labelStyle: const TextStyle(
                          color: Color(0xffd9d9d9),
                          fontSize: 10,
                        ),
                        hintText: 'Re-enter your new password',
                        hintStyle: const TextStyle(color: Color(0xffd9d9d9)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color(0xffD9D9D9),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    /// Change Password Button
                    ElevatedButton(
                      onPressed: () {
                        // Navigate to Login screen after changing the password
                        Get.offAll(LoginView());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff3A5B22),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        child: Text(
                          'Change Password',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
