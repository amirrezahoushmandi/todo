// ignore_for_file: unused_element

import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todo/data.dart';
import 'package:todo/edit_task_screen.dart';

import 'main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                        Icon(Icons.share, color: Colors.white),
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
                  final tasks = box.values.toList();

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
                                final tasksToDelete = box.values
                                    .where((task) => !task.isCompleted)
                                    .toList();

                                for (final task in tasksToDelete) {
                                  await task.delete();
                                }
                              },

                              color: Color(0xffEAEFF5),
                              elevation: 0,
                              child: Row(
                                spacing: 8,
                                children: [
                                  const Text(
                                    'Delete All',
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 146, 155, 163),
                                    ),
                                  ),
                                  Icon(
                                    Icons.delete,
                                    color: Color.fromARGB(255, 146, 155, 163),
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
  const TaskWidget({
    super.key,
    required this.task,
    required this.box,
    required this.taskIndex,
  });

  final Task task;
  final Box<Task> box;
  final int taskIndex;

  @override
  Widget build(BuildContext context) {
    ThemeData themeData = Theme.of(context);

    return Container(
      height: 84,
      decoration: BoxDecoration(
        color: themeData.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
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
