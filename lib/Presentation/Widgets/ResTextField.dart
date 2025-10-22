
import 'package:flutter/material.dart';

class ResponsiveTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const ResponsiveTextField({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isTablet = size.width > 600;

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style:
          TextStyle(fontSize: isTablet ? 18 : 15, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.blueGrey),
        labelText: label,
        labelStyle: TextStyle(
            fontSize: isTablet ? 18 : 15, color: Colors.blueGrey.shade600),
        filled: true,
        fillColor: Colors.blue.shade50.withOpacity(0.3),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blueAccent, width: 1.5),
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }
}