// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';
import '../widgets/auth_header.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'verify_email_screen.dart';

// [TAG: SIGN UP SCREEN] - Notun account create korar screen.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // [TAG: INPUT CONTROLLERS]
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // [TAG: REUSABLE HEADER] - Top circular person_add icon + Create Account
              const AuthHeader(
                icon: Icons.person_add_alt_1,
                title: 'Create Account',
                subtitle: 'Sign up to start managing your tasks',
              ),
              const SizedBox(height: 32),

              // [TAG: FULL NAME INPUT]
              CustomTextField(
                controller: fullNameController,
                hintText: 'Full Name',
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 14),

              // [TAG: EMAIL INPUT]
              CustomTextField(
                controller: emailController,
                hintText: 'Email',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 14),

              // [TAG: PASSWORD INPUT]
              CustomTextField(
                controller: passwordController,
                hintText: 'Password',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 14),

              // [TAG: CONFIRM PASSWORD INPUT]
              CustomTextField(
                controller: confirmPasswordController,
                hintText: 'Confirm Password',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 24),

              // [TAG: SIGN UP BUTTON -> GO TO VERIFY EMAIL]
              // Get.to() diye VerifyEmailScreen e jacche.
              CustomButton(
                text: 'Sign Up',
                onPressed: () {
                  Get.to(() => const VerifyEmailScreen());
                },
              ),
              const SizedBox(height: 24),

              // [TAG: BACK TO LOGIN SCREEN]
              // Get.back() diye ager screen (LoginScreen) e fire jacche.
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: AppColors.textDark, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: const Text(
                      'Log In',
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
