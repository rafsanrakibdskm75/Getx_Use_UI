import 'package:get/get.dart';
import '../models/task_model.dart';

// [TAG: GETX CONTROLLER] - Sob task er list ar CRUD (Add, Edit, Delete) logic ekhane thakbe.
// GetxController use korle UI automatically update hoy jokhon data change hoy.
class TaskController extends GetxController {
  // [TAG: REACTIVE LIST (.obs)] - ".obs" mane observable.
  // Ei list e kono task add/edit/delete hole screen nije thekei refresh hobe.
  final RxList<TaskModel> tasks = <TaskModel>[
    TaskModel(
      id: '1',
      title: 'Learn Flutter widgets',
      description: 'Practice Row, Column, Container and ListView.',
    ),
    TaskModel(
      id: '2',
      title: 'Build the login screen',
      description: 'Email field, password field and a login button.',
    ),
    TaskModel(
      id: '3',
      title: 'Learn GetX navigation',
      description: 'Get.to, Get.back and Get.offAll.',
    ),
    TaskModel(
      id: '4',
      title: 'Connect a REST API',
      description: 'Replace the dummy tasks with real data later.',
    ),
  ].obs;

  // [TAG: ADD TASK] - Notun task list e add korar function.
  void addTask(String title, String description) {
    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      description: description.trim(),
    );
    tasks.add(newTask);
  }

  // [TAG: UPDATE TASK] - Purono task edit kore update korar function.
  void updateTask(String id, String title, String description) {
    final index = tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      tasks[index] = TaskModel(
        id: id,
        title: title.trim(),
        description: description.trim(),
      );
    }
  }

  // [TAG: DELETE TASK] - Task list theke delete korar function.
  void deleteTask(String id) {
    tasks.removeWhere((task) => task.id == id);
  }
}
