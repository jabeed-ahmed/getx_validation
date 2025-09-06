import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool hasError;
  final String? Function(String?)? validator;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.label,
    required this.hasError,
    this.validator,
  });

  OutlineInputBorder get baseBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.0),
    borderSide: const BorderSide(color: Colors.grey, width: 1.5),
  );

  OutlineInputBorder get focusedBorder => baseBorder.copyWith(
    borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
  );

  OutlineInputBorder get errorBorder => baseBorder.copyWith(
    borderSide: const BorderSide(color: Colors.red, width: 2),
  );

  InputDecoration get decoration => InputDecoration(
    labelText: label,
    filled: true,
    fillColor: hasError ? Colors.red.shade50 : Colors.transparent,
    border: baseBorder,
    enabledBorder: baseBorder,
    focusedBorder: focusedBorder,
    errorBorder: errorBorder,
    focusedErrorBorder: errorBorder,
    errorStyle: const TextStyle(color: Colors.red),
  );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: decoration,
      validator: validator,
    );
  }
}
