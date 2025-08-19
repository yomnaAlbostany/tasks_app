import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/features/home/logic/home_provider.dart';
import 'package:task_app/features/tasks/logic/tasks_provider.dart';

class CompleteBar extends StatelessWidget {
  const CompleteBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TasksProvider>(
      builder: (context, _, _) {
        final provider = context.read<TasksProvider>();
        return Consumer<HomeProvider>(
          builder: (context, _, _) {
            final homeprovider = context.read<HomeProvider>();
            return Container(
              decoration: BoxDecoration(
                color:
                    homeprovider.isDark
                        ? Theme.of(context).colorScheme.surface.withAlpha(100)
                        : Theme.of(context).colorScheme.primary,
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFA5A5A5),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            provider.changeIndex(0);
                          },
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color:
                                  provider.currentIndex == 0
                                      ? homeprovider.isDark
                                          ? Theme.of(
                                            context,
                                          ).colorScheme.primary
                                          : Theme.of(
                                            context,
                                          ).colorScheme.surface.withAlpha(230)
                                      : const Color(0xFFA5A5A5),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Text(
                                  'All',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            provider.changeIndex(1);
                          },
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color:
                                  provider.currentIndex == 1
                                      ? homeprovider.isDark
                                          ? Theme.of(
                                            context,
                                          ).colorScheme.primary
                                          : Theme.of(
                                            context,
                                          ).colorScheme.surface.withAlpha(230)
                                      : const Color(0xFFA5A5A5),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Text(
                                  'Completed',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
