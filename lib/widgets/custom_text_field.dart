import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField({
    super.key,
    required this.fieldController,
    required this.fieldName,
    required this.icon,
    this.validator,
  });

  final TextEditingController fieldController;
  final String fieldName;
  final String? Function(String?)? validator;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: fieldController,
        validator: validator,
        decoration: InputDecoration(
          
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
          label: Text(fieldName),
          prefixIcon: Icon(icon),
        ),
      ),
    );
  }
}
