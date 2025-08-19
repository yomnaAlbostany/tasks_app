import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:task_app/core/helper/app_shared_pref.dart';
import 'package:task_app/core/style/app_theme.dart';
import 'package:task_app/features/home/logic/home_provider.dart';
import 'package:task_app/features/splash/ui/splash_screen.dart';
import 'package:task_app/features/tasks/logic/tasks_provider.dart';
import 'package:task_app/features/tasks/models/task_model.dart';

import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSharedPref.init();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskModelAdapter());
  await Hive.openBox<TaskModel>('kTaskBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => TasksProvider()..getTasks(),
        ),
        ChangeNotifierProvider(create: (context)=>HomeProvider())
      ],
      child: Consumer<HomeProvider>(
        builder: (context,_,_) {
          final provider = context.read<HomeProvider>();
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme:provider.isDark?AppTheme.darkTheme():AppTheme.lightTheme(),
            home: const SplashScreen(),
          );
        }
      ),
    );
  }
}
