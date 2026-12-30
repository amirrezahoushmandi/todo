import 'package:hive_ce/hive.dart';

import '../data.dart';

class TaskRepository {
  final Box<Task> box;

  TaskRepository(this.box);

  // Get Tasks
  List<Task> getTasks() {
    return box.values.toList();
  }

  // Watch Tasks
  Stream<BoxEvent> watchTasks() {
    return box.watch();
  }

  // Add Task
  Future<void> addTask(Task task) async {
    await box.add(task);
  }

  // Update Task Completion
  Future<void> updateTaskCompletion(Task task, bool value) async {
    task.isCompleted = value;
    await task.save();
  }

  // Complete Tasks
  Future<void> completeTasks(List<Task> tasks) async {
    for (final task in tasks) {
      task.isCompleted = true;
      await task.save();
    }
  }

  // Move Completed Tasks To Trash
  Future<void> moveCompletedTasksToTrash() async {
    final tasksToDelete = box.values
        .where((task) => task.isCompleted && !task.isDeleted)
        .toList();

    for (final task in tasksToDelete) {
      task.isDeleted = true;
      await task.save();
    }
  }

  // Delete Task Permanently
  Future<void> deleteTask(Task task) async {
    await task.delete();
  }
}
