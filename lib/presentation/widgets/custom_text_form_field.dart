import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String label;
  final Function(String) onChanged;
  final String? errorText;
  final bool obscureText;

  const CustomTextFormField({
    super.key,
    required this.label,
    required this.onChanged,
    this.errorText,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        SizedBox(height: 8),
        TextFormField(
          onChanged: (value) => onChanged(value),
          decoration: InputDecoration(
            errorText: errorText,
          ),
          obscureText: obscureText,
        ),
      ],
    );
  }
}
