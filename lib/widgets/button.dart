import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final double heightButton;
  final double widthButton;
  final VoidCallback? onPressed;
  final Color buttonColor;
  final Color textColor;

  const CustomButton({
    super.key,
    required this.textButton,
    required this.onPressed,        // ← balik lagi
    this.heightButton = 50,         // ← balik lagi
    this.widthButton = double.infinity,
    this.buttonColor = Colors.black,
    this.textColor = Colors.white,
  });

  @override

  Widget build(BuildContext context) {
    return SizedBox(
      height: heightButton,
      width: widthButton,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          textButton,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: textColor, // ← fix: pakai variabel bukan hardcoded
          ),
        ),
      ),
    );
  }
}