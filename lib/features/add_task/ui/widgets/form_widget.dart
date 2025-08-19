import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/core/custom/custom_formfeild.dart';
import 'package:task_app/features/add_task/logic/add_task_provider.dart';
import 'package:task_app/features/tasks/models/task_model.dart';

class FormWidget extends StatelessWidget {
  TaskModel? task;
   FormWidget({super.key,this.task});

  @override
  Widget build(BuildContext context) {
    return Consumer<AddTaskProvider>(
      builder: (context, _, _) {
        final provider = context.read<AddTaskProvider>();
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Form(
                  key: provider.formKey,
                  child: Column(
                    spacing: 14,
                    children: [
                      CustomFormfeild(
                        title: 'Title',
                        hintText: 'Enter title',
                        controller: provider.titleController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter task title';
                          }
                          return null;
                        },
                      ),
                      CustomFormfeild(
                        title: 'Description',
                        hintText: 'Enter description',
                        controller: provider.descriptionController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter task description';
                          }
                          return null;
                        },
                        maxlines: 3,
                      ),
                      CustomFormfeild(
                        title: 'Due Date',
                        readOnly: true,
                        hintText: 'Select date',
                        controller: provider.dateController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select task date';
                          }
                          return null;
                        },
                        icon: Icons.calendar_month,
                        iconMethod: () async {
                          final date = await showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2030),
                          );
                          provider.dateController.text =
                              date.toString().split(' ')[0];
                        },
                      ),
                      CustomFormfeild(
                        title: 'Category',
                        readOnly: true,
                        hintText: 'Select category',
                        controller: provider.categoryController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select task category';
                          }
                          return null;
                        },
                        icon: Icons.arrow_drop_down,
                        iconMethod: () async {
                          showDialog(
                            context: context,
                            builder:
                                (context) => Dialog(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Select Category',
                                        style: TextStyle(fontSize: 18),
                                      ),
                                      DropdownButton(
                                        onChanged: (value) {
                                          provider.categoryController.text =
                                              value!;
                                          Navigator.pop(context);
                                        },
                                        items:
                                            provider.categories
                                                .map(
                                                  (e) => DropdownMenuItem(
                                                    value: e,
                                                    child: Text(e),
                                                  ),
                                                )
                                                .toList(),
                                      ),
                                    ],
                                  ),
                                ),
                          );
                        },
                      ),
                      CustomFormfeild(
                        title: 'Priority',
                        readOnly: true,
                        hintText: 'Select priority',
                        controller: provider.priorityController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select task priority';
                          }
                          return null;
                        },
                        icon: Icons.arrow_drop_down,
                        iconMethod: () async {
                          showDialog(
                            context: context,
                            builder:
                                (context) => Dialog(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Select Priority',
                                        style: TextStyle(fontSize: 18),
                                      ),
                                      DropdownButton(
                                        onChanged: (value) {
                                          provider.priorityController.text =
                                              value!;
                                          Navigator.pop(context);
                                        },
                                        items:
                                            provider.priorites
                                                .map(
                                                  (e) => DropdownMenuItem(
                                                    value: e,
                                                    child: Text(e),
                                                  ),
                                                )
                                                .toList(),
                                      ),
                                    ],
                                  ),
                                ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
