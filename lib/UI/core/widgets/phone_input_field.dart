import 'package:events_project/UI/core/constants/App_colors.dart';
import 'package:flutter/material.dart';

class PhoneInputField extends StatelessWidget {
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const PhoneInputField({super.key, this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      validator: validator,
      decoration: InputDecoration(
        hintText: "Enter your phone number",
        prefixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            SizedBox(width: 10),
            Icon(Icons.phone, color: AppColors.redColor),
            SizedBox(width: 5),
            VerticalDivider(color: AppColors.redColor, thickness: 1),
            SizedBox(width: 5),
          ],
        ),
        filled: true,
        fillColor: Colors.red[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
