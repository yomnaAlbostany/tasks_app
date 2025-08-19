import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/features/add_task/ui/add_task_screen.dart';
import 'package:task_app/features/filters/ui/filters_screen.dart';
import 'package:task_app/features/home/logic/home_provider.dart';
import 'package:task_app/features/tasks/ui/widgets/complete_bar.dart';
import 'package:task_app/features/tasks/ui/widgets/list_tasks.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Tasks'),
        actions: [
          
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FiltersScreen()),
              );
            },
            icon: Icon(Icons.filter_alt),
          ),
          Consumer<HomeProvider>(
            builder: (context, _, _) {
              final provider = context.read<HomeProvider>();
              return IconButton(
                onPressed: () {
                  if (provider.isDark) {
                    provider.changeTheme(false);
                  } else {
                    provider.changeTheme(true);
                  }
                  log(provider.isDark.toString());
                },
                icon:provider.isDark? Icon(Icons.nights_stay):Icon(Icons.wb_sunny),
              );
            },
          ),
        ],
      ),
      body: Column(children: [CompleteBar(), ListTasks()]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTaskScreen()),
          );
          // .then((value) {
          //   if (value==true) {
          //     context.read<TasksProvider>().filterTasks();

          //   }

          // });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
