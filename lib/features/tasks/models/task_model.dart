import 'package:hive/hive.dart';
part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  String title;
  @HiveField(1)
  String descreption;
  @HiveField(2)
  String date;
  @HiveField(3)
  String category;
  @HiveField(4)
  String priority;
  @HiveField(5)
  bool isCompleted;

  TaskModel({
    required this.title,
    required this.descreption,
    required this.date,
    required this.category,
    required this.priority,
    this.isCompleted = false,
  });
}
