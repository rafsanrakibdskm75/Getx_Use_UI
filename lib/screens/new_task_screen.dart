// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

// [TAG: NEW TASK SCREEN] - Notun task add korar screen.
class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  // [TAG: INPUT CONTROLLERS]
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  // [TAG: GETX FIND CONTROLLER]
  final TaskController taskController = Get.find<TaskController>();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // [TAG: SAVE NEW TASK FUNCTION]
  void _createTask() {
    if (titleController.text.trim().isEmpty) {
      Get.snackbar(
        'Missing Title',
        'Please enter a task title first.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Controller e notun task add kori, tarpor Get.back() diye MyTasksScreen e fire jai
    taskController.addTask(
      titleController.text,
      descriptionController.text,
    );
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      // [TAG: APPBAR WITH BACK BUTTON]
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBg,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: AppColors.textDark,
          ),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'New Task',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // [TAG: SCREEN HEADING]
            const Text(
              'What do you need to do?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 20),

            // [TAG: TITLE INPUT]
            CustomTextField(
              controller: titleController,
              hintText: 'Title',
              prefixIcon: Icons.title,
            ),
            const SizedBox(height: 16),

            // [TAG: DESCRIPTION INPUT (MULTI-LINE)]
            CustomTextField(
              controller: descriptionController,
              hintText: 'Description',
              maxLines: 5,
            ),
            const SizedBox(height: 24),

            // [TAG: CREATE TASK BUTTON]
            CustomButton(
              text: 'Create Task',
              icon: Icons.add_task,
              onPressed: _createTask,
            ),
          ],
        ),
      ),
    );
  }
}
