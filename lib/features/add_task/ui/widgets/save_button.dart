import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/features/add_task/logic/add_task_provider.dart';
import 'package:task_app/features/tasks/models/task_model.dart';

class SaveButton extends StatelessWidget {
  TaskModel? task;
  int? index;
  SaveButton({super.key, this.task,this.index});

  @override
  Widget build(BuildContext context) {
    return Consumer<AddTaskProvider>(
      builder: (context, _, _) {
        final provider = context.read<AddTaskProvider>();
        return SizedBox(
          child: MaterialButton(
            onPressed: () {
              if (index == null) {
                provider.addTask(context);
              } else {
                provider.editTask(context, index!);
              }
            },
            child: Container(
              margin: EdgeInsets.all(8),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Text(
                    'Save',
                    style: TextStyle(
                      fontSize: 23,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
