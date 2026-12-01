// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// [TAG: REUSABLE TEXT FIELD] - Login, Sign Up, Verify Email, New Task, Edit Task
// sob screen e same design er input box bar bar na likhe ei widget ta reuse korbo.
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? label; // Optional: Edit Task screen e upore choto label dekhanor jonno
  final IconData? prefixIcon;
  final bool obscureText;
  final int maxLines;
  final TextInputType keyboardType;
  final int? maxLength;
  final TextAlign textAlign;
  final TextStyle? textStyle;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.label,
    this.prefixIcon,
    this.obscureText = false,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.textAlign = TextAlign.start,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // [TAG: OPTIONAL LABEL] - Jodi label dewa thake tahole input box er upore dekhabe
        if (label != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 6),
            child: Text(
              label!,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],

        // [TAG: INPUT BOX] - Rounded light grey TextField
        TextField(
          controller: controller,
          obscureText: obscureText,
          maxLines: maxLines,
          keyboardType: keyboardType,
          maxLength: maxLength,
          textAlign: textAlign,
          style: textStyle ??
              const TextStyle(
                fontSize: 15,
                color: AppColors.textDark,
              ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: textStyle?.copyWith(color: AppColors.textGrey) ??
                const TextStyle(
                  fontSize: 15,
                  color: AppColors.textGrey,
                ),
            counterText: '', // maxLength thakle nicher "0/4" counter hide korbe
            filled: true,
            fillColor: AppColors.inputBg,
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: AppColors.textGrey, size: 20)
                : null,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: maxLines > 1 ? 16 : 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
