import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:task_app/core/helper/app_shared_pref.dart';
import 'package:task_app/features/tasks/models/task_model.dart';

class TasksProvider extends ChangeNotifier {
  int currentIndex = 0;
  Map<String, bool> filters = {
    'Study': false,
    'Work': false,
    'Travel': false,
    'Low': false,
    'Meduim': false,
    'High': false,
  };
  void changeIndex(int index) {
    currentIndex = index;
    filterTasks();
  }

  List<TaskModel> allTasks = [];
  List<TaskModel> tasks = [];
  void getTasks() async {
    final box = Hive.box<TaskModel>('kTaskBox');
    allTasks = box.values.toList();
    tasks = List.from(allTasks);
    notifyListeners();
  }

  // deleteTask(int index) async {
  //   final box = Hive.box<TaskModel>('kTaskBox');
  //   await box.deleteAt(index);
  //   allTasks.removeAt(index);
  //   filterTasks();
  // }

  deleteTask(TaskModel task) async {
    await task.delete();
    allTasks.remove(task);
    filterTasks();
  }

  completeTask(TaskModel task, bool value) async {
    // final box = Hive.box<TaskModel>('kTaskBox');
    // final task = tasks[index];
    task.isCompleted = value;
    // await box.putAt(index, task);
    await task.save();
    int index = allTasks.indexOf(task);
    allTasks[index] = task;
    filterTasks();
  }

  loadFilters() {
    for (var element in filters.keys) {
      filters[element] = AppSharedPref.getbool(element) ?? false;
    }
    notifyListeners();
  }

  changeFilter(String key, bool value) async {
    await AppSharedPref.setbool(key, value);
    // loadFilters();
    filterTasks();
  }

  List<String> filtersWork = [];
  filterTasks() {
    filtersWork = [];
    loadFilters();
    getTasks();
    filters.forEach((key, value) {
      if (value) {
        filtersWork.add(key);
      }
    });
    if (filtersWork.isEmpty) {
      if (currentIndex == 0) {
        tasks = List.from(allTasks);
      } else {
        tasks = allTasks.where((e) => e.isCompleted == true).toList();
      }
    } else {
      var base =
          currentIndex == 0
              ? allTasks
              : allTasks.where((e) => e.isCompleted == true).toList();
      tasks =
          base
              .where(
                (e) =>
                    filtersWork.contains(e.category) ||
                    filtersWork.contains(e.priority),
              )
              .toList();
    }
    notifyListeners();
  }
}
