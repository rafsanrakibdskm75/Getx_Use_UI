// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// [TAG: REUSABLE AUTH HEADER] - Login, Sign Up ar Verify Email screen er uporer
// gol icon + bold title + grey subtitle er common widget.
class AuthHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const AuthHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // [TAG: CIRCULAR ICON BADGE] - Light purple circle er vitore icon
        Container(
          width: 72,
          height: 72,
          decoration: const BoxDecoration(
            color: AppColors.iconCircleBg,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 32,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 22),

        // [TAG: HEADING TITLE]
        Text(
          title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 8),

        // [TAG: SUBTITLE TEXT]
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textGrey,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
