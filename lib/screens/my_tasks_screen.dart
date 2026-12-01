// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/task_card.dart';
import 'edit_task_screen.dart';
import 'login_screen.dart';
import 'new_task_screen.dart';

// [TAG: MY TASKS SCREEN] - User er sob task list dekhanor main home screen.
class MyTasksScreen extends StatelessWidget {
  const MyTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // [TAG: GETX FIND CONTROLLER] - main.dart e create kora TaskController ke khuje ber kori.
    final TaskController controller = Get.find<TaskController>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      // [TAG: APPBAR] - Center title "My Tasks" ar right side e Logout button
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBg,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'My Tasks',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          // [TAG: LOGOUT BUTTON] - Get.offAll() diye LoginScreen e fire jabe
          IconButton(
            icon: const Icon(Icons.logout, color: AppColors.textDark),
            tooltip: 'Log Out',
            onPressed: () {
              Get.offAll(() => const LoginScreen());
            },
          ),
        ],
      ),

      // [TAG: REACTIVE BODY WITH Obx] - Obx() watch kore controller.tasks change holo kina.
      // Kono task add, edit, ba delete holei ei list ta automatically refresh hobe!
      body: Obx(() {
        if (controller.tasks.isEmpty) {
          return const Center(
            child: Text(
              'No tasks yet. Tap "+ New Task" to add one!',
              style: TextStyle(color: AppColors.textGrey, fontSize: 15),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
          itemCount: controller.tasks.length,
          itemBuilder: (context, index) {
            final task = controller.tasks[index];

            // [TAG: REUSABLE TASK CARD]
            return TaskCard(
              task: task,
              // Edit button click korle selected task niye EditTaskScreen e jabe
              onEdit: () {
                Get.to(() => EditTaskScreen(task: task));
              },
              // Delete button click korle controller theke task ta delete hobe
              onDelete: () {
                controller.deleteTask(task.id);
              },
            );
          },
        );
      }),

      // [TAG: FLOATING ACTION BUTTON] - "+ New Task" button click korle NewTaskScreen open hobe
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.to(() => const NewTaskScreen());
        },
        backgroundColor: AppColors.fabBg,
        foregroundColor: AppColors.primary,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        icon: const Icon(Icons.add),
        label: const Text(
          'New Task',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
