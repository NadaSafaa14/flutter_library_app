import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomTextFormField extends StatelessWidget {
  IconData icon;
  String title;
  bool obscure;
  IconData? suffixIcon;
  String? Function(String?)? validator;
  void Function()? onSuffixPressed;
  TextEditingController controller;

  CustomTextFormField({
    super.key,
    required this.controller,
    required this.icon,
    required this.obscure,
    this.suffixIcon,
    required this.title,
    this.validator,
    this.onSuffixPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.grey),
        labelText: title,
        suffixIcon: suffixIcon != null
            ? IconButton(
                onPressed: onSuffixPressed,
                icon: Icon(suffixIcon, color: Colors.grey),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey),
        ),

        focusColor: Colors.blueAccent,

        floatingLabelStyle: TextStyle(color: Colors.blueAccent),
      ),
      cursorColor: Colors.blueAccent,
    );
  }
}
