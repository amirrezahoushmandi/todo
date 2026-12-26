
import 'package:hive_ce_flutter/adapters.dart';

part 'data.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String naem = '';

  @HiveField(1)
  bool isCompleted = false;

  @HiveField(2)
  Priority priority = Priority.low;

  @HiveField(3)
  bool isDeleted = false;
}

@HiveType(typeId: 1)
enum Priority {
  @HiveField(0)
  low,

  @HiveField(1)
  medium,

  @HiveField(2)
  high,
}
