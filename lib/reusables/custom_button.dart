import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double? width;
  final double? height;
  final double? fontSize;

  const CustomButton(
      {super.key,
      required this.text,
      required this.onTap,
      this.width,
      this.height,
      this.fontSize});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width ?? Get.width * 0.8,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff3A5B22),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          child: Text(
            text,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
              fontSize: fontSize ?? 13,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
