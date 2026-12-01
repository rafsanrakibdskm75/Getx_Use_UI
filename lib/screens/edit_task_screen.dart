// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../models/task_model.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

// [TAG: EDIT TASK SCREEN] - Purono task edit kore update korar screen.
class EditTaskScreen extends StatefulWidget {
  // MyTasksScreen theke je task ta edit korte click kora hoyeche seta ekhane ashbe
  final TaskModel task;

  const EditTaskScreen({
    super.key,
    required this.task,
  });

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  // [TAG: INPUT CONTROLLERS] - Purono title & description age thekei box e bosano thakbe
  late final TextEditingController titleController;
  late final TextEditingController descriptionController;

  // [TAG: GETX FIND CONTROLLER]
  final TaskController taskController = Get.find<TaskController>();

  @override
  void initState() {
    super.initState();
    // Screen open howar sathe sathe purono data text box e set kore dichi
    titleController = TextEditingController(text: widget.task.title);
    descriptionController = TextEditingController(text: widget.task.description);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // [TAG: UPDATE TASK FUNCTION]
  void _updateTask() {
    if (titleController.text.trim().isEmpty) {
      Get.snackbar(
        'Missing Title',
        'Task title cannot be empty.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Controller e task update kore Get.back() diye MyTasksScreen e fire jai
    taskController.updateTask(
      widget.task.id,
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
          'Edit Task',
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
              'Update your task',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 18),

            // [TAG: TITLE INPUT WITH LABEL]
            CustomTextField(
              label: 'Title',
              controller: titleController,
              hintText: 'Title',
              prefixIcon: Icons.title,
            ),
            const SizedBox(height: 16),

            // [TAG: DESCRIPTION INPUT WITH LABEL]
            CustomTextField(
              label: 'Description',
              controller: descriptionController,
              hintText: 'Description',
              maxLines: 5,
            ),
            const SizedBox(height: 24),

            // [TAG: UPDATE TASK BUTTON]
            CustomButton(
              text: 'Update Task',
              icon: Icons.save_outlined,
              onPressed: _updateTask,
            ),
          ],
        ),
      ),
    );
  }
}
