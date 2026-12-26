// ignore_for_file: unused_element

import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todo/data.dart';
import 'package:todo/edit_task_screen.dart';
import 'package:todo/trash%20Screen.dart';

import 'main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool get hasSelectedTasks {
    final box = Hive.box<Task>(taskBoxName);

    return box.values.any((task) => task.isCompleted && !task.isDeleted);
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Task>(taskBoxName);
    final themeData = Theme.of(context);

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => EditTaskScreen()));
        },
        label: Row(children: [Text('Add New Task'), Icon(Icons.add)]),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    themeData.colorScheme.primary,
                    themeData.colorScheme.primaryContainer,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(33, 40, 33, 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'To Do List',
                          style: themeData.textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => const TrashScreen(),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.white,
                              ),
                            ),
                            const Icon(Icons.share, color: Colors.white),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Container(
                      height: 43,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search tasks...',
                          hintStyle: TextStyle(color: Colors.grey.shade500),
                          border: InputBorder.none,
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ValueListenableBuilder<Box<Task>>(
                valueListenable: box.listenable(),
                builder: (context, box, child) {
                  final tasks = box.values
                      .where((task) => !task.isDeleted)
                      .toList();

                  return ListView.separated(
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 20);
                    },
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 100),
                    itemCount: tasks.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Today',
                                    style: themeData.textTheme.bodyLarge,
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.deepPurpleAccent,
                                    borderRadius: BorderRadius.circular(1.0),
                                  ),
                                  width: 70,
                                  height: 3,
                                  margin: EdgeInsets.only(top: 2),
                                ),
                              ],
                            ),
                            MaterialButton(
                              onPressed: () async {
                                if (!hasSelectedTasks) {
                                  for (final task in tasks) {
                                    task.isCompleted = true;
                                    await task.save();
                                  }
                                } else {
                                  final tasksToDelete = box.values
                                      .where(
                                        (task) =>
                                            task.isCompleted && !task.isDeleted,
                                      )
                                      .toList();

                                  for (final task in tasksToDelete) {
                                    task.isDeleted = true;
                                    await task.save();
                                  }
                                }
                              },
                              color: Color(0xffEAEFF5),
                              elevation: 2,
                              child: Row(
                                spacing: 8,
                                children: [
                                  Text(
                                    hasSelectedTasks ? 'Delete' : 'Select All',
                                    style: TextStyle(
                                      color: hasSelectedTasks
                                          ? Colors.red
                                          : Colors.black,
                                    ),
                                  ),
                                  Icon(
                                    hasSelectedTasks
                                        ? Icons.delete
                                        : Icons.select_all,
                                    color: hasSelectedTasks
                                        ? Colors.red
                                        : Colors.black,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      } else {
                        final task = tasks[index - 1];
                        return TaskWidget(
                          task: task,
                          box: box,
                          taskIndex: index - 1,
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TaskWidget extends StatelessWidget {
  TaskWidget({
    super.key,
    required this.task,
    required this.box,
    required this.taskIndex,
  });

  Color get priorityColor => switch (task.priority) {
    Priority.low => Colors.blue,
    Priority.medium => Colors.orange,
    Priority.high => Colors.red,
  };

  final Task task;
  final Box<Task> box;
  final int taskIndex;

  @override
  Widget build(BuildContext context) {
    ThemeData themeData = Theme.of(context);

    print('Task: ${task.naem}');
    print('Priority: ${task.priority}');
    print('Color: $priorityColor');

    return Container(
      height: 84,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: Colors.blueGrey[50],
        border: Border(right: BorderSide(color: priorityColor, width: 4)),
      ),
      child: Row(
        children: [
          Checkbox(
            value: task.isCompleted,
            onChanged: (value) async {
              task.isCompleted = value ?? false;
              await task.save();
            },
          ),
          Expanded(
            child: Text(
              task.naem,
              style: TextStyle(
                fontSize: 13,
                decoration: task.isCompleted
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
