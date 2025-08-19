import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/core/helper/app_shared_pref.dart';
import 'package:task_app/features/tasks/logic/tasks_provider.dart';

class FiltersScreen extends StatelessWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Filters')),
      body: Consumer<TasksProvider>(
        builder: (context, _, _) {
          final provider = context.read<TasksProvider>();
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 22, 
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.primary),
                ),
                filter(context,provider,'Study'),
                filter(context,provider,'Work'),
                filter(context,provider,'Travel'),
                Text(
                  'Priorites',
                  style: TextStyle(
                    fontSize: 22, 
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.primary),
                ),
                filter(context,provider, 'Low'),
                filter(context,provider, 'Meduim'),
                filter(context,provider, 'High'),
              ],
            ),
          );
        },
      ),
    );
  }

  Row filter(BuildContext context, TasksProvider provider,String key) {
    return Row(
                children: [
                  Expanded(
                    child: Text(
                      key,
                      style: TextStyle(
                        fontSize: 20,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                  Checkbox(
                    value: AppSharedPref.getbool(key)??false,
                    onChanged: (value) {
                      provider.changeFilter(key, value!);
                    },
                  ),
                  
                ],
              );
  }
}
