// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/task_controller.dart';
import 'screens/login_screen.dart';
import 'theme/app_colors.dart';

// [TAG: APP ENTRY POINT] - App ekhan theke start hoy.
void main() {
  // [TAG: GETX PUT CONTROLLER] - TaskController ke memory te register kori,
  // jate app er jekono screen theke Get.find<TaskController>() diye access kora jay.
  Get.put(TaskController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // [TAG: GetMaterialApp] - MaterialApp er bodole GetMaterialApp use korte hoy
    // jate Get.to(), Get.back(), Get.offAll(), ar Get.snackbar() kaj kore.
    return GetMaterialApp(
      title: 'My Tasks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.scaffoldBg,
      ),
      // [TAG: FIRST SCREEN] - App open hole prothome LoginScreen dekhabe
      home: const LoginScreen(),
    );
  }
}
