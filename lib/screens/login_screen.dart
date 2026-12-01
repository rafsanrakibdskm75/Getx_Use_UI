// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_use_ui/screens/verify_email_screen.dart';
import '../theme/app_colors.dart';
import '../widgets/auth_header.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'my_tasks_screen.dart';
import 'sign_up_screen.dart';

// [TAG: LOGIN SCREEN] - App open hole user prothome ei screen ta dekhbe.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // [TAG: INPUT CONTROLLERS] - TextField theke user er lekha text pawar jonno
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    // [TAG: MEMORY CLEANUP] - Screen bondho hole controller gulo dispose kore memory free kori
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
          child: Column(
            children: [
              const SizedBox(height: 24),

              // [TAG: REUSABLE HEADER] - Top circular lock icon + Welcome Back text
              const AuthHeader(
                icon: Icons.lock_outline,
                title: 'Welcome Back',
                subtitle: 'Log in to see your tasks',
              ),
              const SizedBox(height: 36),

              // [TAG: EMAIL INPUT]
              CustomTextField(
                controller: emailController,
                hintText: 'Email',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // [TAG: PASSWORD INPUT]
              CustomTextField(
                controller: passwordController,
                hintText: 'Password',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 8),

              // [TAG: FORGOT PASSWORD LINK]
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // [TAG: GETX SNACKBAR] - Choto notification message dekhanor jonno
                    Get.snackbar(
                      'Forgot Password',
                      'Password reset link will be sent to your email.',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // [TAG: LOGIN BUTTON + GETX NAVIGATION]
              // Get.offAll() purono sob screen clear kore MyTasksScreen e niye jay,
              // jate back button press korle abar Login screen e na fire ashe.
              CustomButton(
                text: 'Log In',
                onPressed: () {
                  Get.offAll(() => const VerifyEmailScreen());
                },
              ),
              const SizedBox(height: 24),

              // [TAG: GO TO SIGN UP SCREEN]
              // Get.to() notun screen e jawar jonno use hoy (back press korle fire asha jay).
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: AppColors.textDark, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => const SignUpScreen());
                    },
                    child: const Text(
                      'Sign Up',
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
