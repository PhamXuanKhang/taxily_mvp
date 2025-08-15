import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
class CustomTextFormField extends StatelessWidget {
final String label;
final String hintText;
final bool obscureText;
final String? helperText;
final TextInputType? keyboardType;
const CustomTextFormField({
super.key,
required this.label,
required this.hintText,
this.obscureText = false,
this.helperText,
this.keyboardType,
});
@override
Widget build(BuildContext context) {
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
label,
style: const TextStyle(
fontSize: 14,
fontWeight: FontWeight.w600,
color: AppColors.textTertiary,
),
),
const SizedBox(height: 8),
TextFormField(
obscureText: obscureText,
keyboardType: keyboardType,
decoration: InputDecoration(
hintText: hintText,
filled: true,
fillColor: Colors.white,
contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(8),
borderSide: const BorderSide(color: AppColors.border, width: 2),
),
enabledBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(8),
borderSide: const BorderSide(color: AppColors.border, width: 2),
),
focusedBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(8),
borderSide: const BorderSide(color: AppColors.primary, width: 2),
),
),
),
if (helperText != null) ...[
const SizedBox(height: 4),
Text(
helperText!,
style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
),
]
],
);
}
}