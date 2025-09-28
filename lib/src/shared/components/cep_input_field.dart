import 'package:flutter/material.dart';

class CepInputField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final Function(String) onChanged;

  const CepInputField({
    super.key,
    required this.controller,
    this.labelText = 'CEP',
    this.hintText = 'Digite o CEP...',
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        border: OutlineInputBorder(),
      ),
      onChanged: onChanged,
    );
  }
}