// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';
import '../widgets/auth_header.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'my_tasks_screen.dart';

// [TAG: VERIFY EMAIL SCREEN] - 4-digit OTP code diye email verify korar screen.
class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  // [TAG: OTP INPUT CONTROLLER]
  final TextEditingController otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      // [TAG: APPBAR WITH BACK BUTTON] - Get.back() diye Sign Up screen e fera jay
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: AppColors.textDark,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // [TAG: REUSABLE HEADER] - Mail check icon + Verify Email text
              const AuthHeader(
                icon: Icons.mark_email_read_outlined,
                title: 'Verify Email',
                subtitle: 'Enter the 4-digit code we sent\nto your email address',
              ),
              const SizedBox(height: 36),

              // [TAG: 4-DIGIT OTP INPUT FIELD]
              CustomTextField(
                controller: otpController,
                hintText: '0000',
                maxLength: 4,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                textStyle: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 16,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 24),

              // [TAG: VERIFY BUTTON -> GO TO MY TASKS]
              // Get.offAll() purono sob auth screen clear kore MyTasksScreen open korbe.
              CustomButton(
                text: 'Verify',
                onPressed: () {
                  Get.offAll(() => const MyTasksScreen());
                },
              ),
              const SizedBox(height: 24),

              // [TAG: RESEND CODE LINK]
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Didn't get the code? ",
                    style: TextStyle(color: AppColors.textDark, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.snackbar(
                        'Code Resent',
                        'A new 4-digit code has been sent to your email.',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    child: const Text(
                      'Resend',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
