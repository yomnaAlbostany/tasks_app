import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/features/add_task/ui/add_task_screen.dart';
import 'package:task_app/features/tasks/logic/tasks_provider.dart';

class ListTasks extends StatelessWidget {
  const ListTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TasksProvider>(
      builder: (context, _, _) {
        final provider = context.read<TasksProvider>();
        return Expanded(
          child: ListView.separated(
            itemBuilder:
                (context, index) => Dismissible(
                  direction: DismissDirection.startToEnd,
                  background: Container(
                    decoration: BoxDecoration(color: const Color.fromARGB(255, 188, 48, 38).withAlpha(230)),
                  ),
                  key: ValueKey(provider.tasks[index].key.toString()),
                  onDismissed:
                      (direction) => provider.deleteTask(provider.tasks[index]),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 17,
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddTaskScreen(task: provider.tasks[index],index: index,),
                          ),
                        );
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: provider.tasks[index].isCompleted,
                            onChanged: (value) {
                              provider.completeTask(
                                provider.tasks[index],
                                value!,
                              );
                            },
                          ),
                          Expanded(
                            child: Column(
                              spacing: 2,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        provider.tasks[index].title,
                                        style: TextStyle(
                                          fontSize: 21,
                                          fontWeight: FontWeight.w500,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary.withAlpha(70),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 2,
                                          horizontal: 5,
                                        ),
                                        child: Text(
                                          provider.tasks[index].category,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color:
                                                Theme.of(
                                                  context,
                                                ).colorScheme.primary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  provider.tasks[index].date,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        provider.tasks[index].descreption,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w400,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 5,
                                        horizontal: 5,
                                      ),
                                      child: Text(
                                        provider.tasks[index].priority,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            separatorBuilder:
                (_, _) => SizedBox(),
            itemCount: provider.tasks.length,
          ),
        );
      },
    );
  }
}
