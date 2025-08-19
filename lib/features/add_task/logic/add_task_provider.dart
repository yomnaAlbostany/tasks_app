import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:task_app/features/tasks/logic/tasks_provider.dart';
import 'package:task_app/features/tasks/models/task_model.dart';

class AddTaskProvider extends ChangeNotifier {
  List<String> categories = ['Study', 'Work', 'Travel', 'Other'];
  List<String> priorites = ['Low', 'Meduim', 'High'];
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final dateController = TextEditingController();
  final categoryController = TextEditingController();
  final priorityController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void addTask(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      TaskModel task = TaskModel(
        title: titleController.text,
        descreption: descriptionController.text,
        date: dateController.text,
        category: categoryController.text,
        priority: priorityController.text,
      );
      final box = Hive.box<TaskModel>('kTaskBox');
      await box.add(task);
      context.read<TasksProvider>().filterTasks();
      notifyListeners();
      final snackBar = SnackBar(
        content: Text(
          'The task added succesfully',
          style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Navigator.pop(context,true);
    }
  }

  getValues(TaskModel? task) {
    if (task != null) {
      titleController.text = task.title;
      descriptionController.text = task.descreption;
      dateController.text = task.date;
      categoryController.text = task.category;
      priorityController.text = task.priority;
    }
    notifyListeners();
  }

  void editTask(BuildContext context, int index) async {
    if (formKey.currentState!.validate()) {
      TaskModel task = TaskModel(
        title: titleController.text,
        descreption: descriptionController.text,
        date: dateController.text,
        category: categoryController.text,
        priority: priorityController.text,
      );
      final box = Hive.box<TaskModel>('kTaskBox');
      await box.putAt(index, task);
      context.read<TasksProvider>().filterTasks();
      notifyListeners();
      final snackBar = SnackBar(
        content: Text(
          'The task edited succesfully',
          style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Navigator.pop(context,true);
    }
  }
}
