import 'package:flutter/material.dart';
import 'package:taxily/src/constants/app_colors.dart';
class SecondaryButton extends StatelessWidget {
final String text;
final VoidCallback onPressed;
const SecondaryButton({super.key, required this.text, required this.onPressed});
@override
Widget build(BuildContext context) {
return OutlinedButton(
onPressed: onPressed,
style: OutlinedButton.styleFrom(
foregroundColor: AppColors.primary,
side: const BorderSide(color: AppColors.primary, width: 2),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
),
child: Text(
text,
style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
),
);
}
}