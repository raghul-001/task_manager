import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/core/theme/app_pallete.dart';
import 'package:task_manager/shared/extention.dart';

class LoginWidget extends StatelessWidget {
  const LoginWidget({
    super.key,
    required this.hintText,
    required this.onchange,
    this.validator,
    required this.controller,
    this.suffix,
    this.obscureText = false,
    this.inputFormatters,
  });
  final String hintText;
  final ValueChanged onchange;
  final FormFieldValidator<String>? validator;
  final TextEditingController controller;
  final Widget? suffix;
  final bool obscureText;
  final List<TextInputFormatter>? inputFormatters;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      onChanged: onchange,
      inputFormatters: inputFormatters,
      style: GoogleFonts.inter(
        color: Color(0xff000000),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(hintText: hintText, suffixIcon: suffix),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onTap, required this.child});
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 56,
        width: context.screenWidth,
        decoration: BoxDecoration(
          color: AppPallete.primaryColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: child,
      ),
    );
  }
}
