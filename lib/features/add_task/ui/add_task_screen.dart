import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/features/add_task/logic/add_task_provider.dart';
import 'package:task_app/features/add_task/ui/widgets/form_widget.dart';
import 'package:task_app/features/add_task/ui/widgets/save_button.dart';
import 'package:task_app/features/tasks/models/task_model.dart';

class AddTaskScreen extends StatelessWidget {
  TaskModel? task;
  int? index;
  AddTaskScreen({super.key, this.task,this.index});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AddTaskProvider()..getValues(task),
      child: Scaffold(
        appBar: AppBar(
          title: Text(task == null ? 'Add Task' : 'Edit Task'),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(child: FormWidget(task: task)),
              SaveButton(task: task,index: index,),
            ],
          ),
        ),
      ),
    );
  }
}
