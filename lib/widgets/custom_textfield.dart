import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool obscure;

  final String? Function(String?)?validator;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.obscure=false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:const EdgeInsets.symmetric(vertical:10),
      child:
      TextFormField(
        controller:controller,
        obscureText:obscure,
        validator:validator,
        decoration:
        InputDecoration(
          hintText: hint,
          border:OutlineInputBorder(
            borderRadius:BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}