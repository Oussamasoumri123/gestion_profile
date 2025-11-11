import 'package:flutter/material.dart';

class EditField extends StatelessWidget {
  final String label;
  final String? initialValue;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscure;

  const EditField({
    super.key,
    required this.label,
    required this.controller,
    this.initialValue,
    this.keyboardType = TextInputType.text,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    if (initialValue != null && controller.text.isEmpty) {
      controller.text = initialValue!;
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        validator: (v) {
          if ((v ?? '').isEmpty) return 'Champ requis';
          return null;
        },
      ),
    );
  }
}
