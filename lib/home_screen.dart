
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
  String searchQuery = '';

  bool get hasSelectedTasks {
    final box = Hive.box<Task>(taskBoxName);

    return box.values.any(
      (task) => task.isCompleted && !task.isDeleted,
    );
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Task>(taskBoxName);
    final themeData = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xffEDE8FF),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xff794CFF).withOpacity(0.85),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
          side: BorderSide(
            color: Colors.white.withOpacity(0.6),
            width: 1.5,
          ),
        ),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => EditTaskScreen(),
            ),
          );
        },
        label: const Row(
          children: [
            Text(
              'Add New Task',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.add, color: Colors.white),
          ],
        ),
      ),
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xffE5DCFF),
                  Color(0xffF5F1FF),
                  Color(0xffDCD0FF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Background decorations
          Positioned(
            top: 100,
            left: -60,
            child: _blurCircle(
              const Color(0xffA88AFF),
              150,
            ),
          ),

          Positioned(
            top: 400,
            right: -80,
            child: _blurCircle(
              const Color(0xffB9A5FF),
              200,
            ),
          ),

          Positioned(
            bottom: 40,
            left: 80,
            child: _blurCircle(
              const Color(0xffD1C2FF),
              130,
            ),
          ),

          SafeArea(
            top: false,
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    36,
                    16,
                    12,
                  ),
                  child: GlassContainer(
                    radius: 28,
                    opacity: 0.30,
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      25,
                      20,
                      20,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'To Do List',
                              style: themeData.textTheme.headlineSmall
                                  ?.copyWith(
                                color: const Color(0xff302052),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const TrashScreen(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Color(0xff493477),
                                  ),
                                ),
                                const Icon(
                                  Icons.share,
                                  color: Color(0xff493477),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Search
                        GlassContainer(
                          radius: 30,
                          opacity: 0.65,
                          padding: EdgeInsets.zero,
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                searchQuery = value.toLowerCase();
                              });
                            },
                            decoration: InputDecoration(
                              hintText: 'Search tasks...',
                              hintStyle: TextStyle(
                                color: Colors.grey.shade600,
                              ),
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.grey.shade600,
                              ),
                              border: InputBorder.none,
                              contentPadding:
                                  const EdgeInsets.symmetric(
                                vertical: 13,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Tasks with Stream
                Expanded(
                  child: StreamBuilder<BoxEvent>(
                    stream: box.watch(),
                    builder: (context, snapshot) {
                      final tasks = box.values.where((task) {
                        return !task.isDeleted &&
                            task.naem.toLowerCase().contains(
                                  searchQuery,
                                );
                      }).toList();

                      return ListView.separated(
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: 14);
                        },
                        padding: const EdgeInsets.fromLTRB(
                          18,
                          12,
                          18,
                          110,
                        ),
                        itemCount: tasks.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 8,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Today',
                                        style: themeData
                                            .textTheme.titleLarge
                                            ?.copyWith(
                                          color: const Color(
                                            0xff302052,
                                          ),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Container(
                                        width: 55,
                                        height: 4,
                                        margin: const EdgeInsets.only(
                                          top: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xff794CFF,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Select All / Delete
                                  GlassContainer(
                                    radius: 18,
                                    opacity: 0.65,
                                    padding: EdgeInsets.zero,
                                    child: MaterialButton(
                                      elevation: 0,
                                      onPressed: () async {
                                        if (!hasSelectedTasks) {
                                          for (final task in tasks) {
                                            task.isCompleted = true;
                                            await task.save();
                                          }
                                        } else {
                                          final tasksToDelete =
                                              box.values
                                                  .where(
                                            (task) =>
                                                task.isCompleted &&
                                                !task.isDeleted,
                                          ).toList();

                                          for (final task
                                              in tasksToDelete) {
                                            task.isDeleted = true;
                                            await task.save();
                                          }
                                        }
                                      },
                                      child: Row(
                                        children: [
                                          Text(
                                            hasSelectedTasks
                                                ? 'Delete'
                                                : 'Select All',
                                            style: TextStyle(
                                              color: hasSelectedTasks
                                                  ? Colors.red
                                                  : const Color(
                                                      0xff493477,
                                                    ),
                                              fontWeight:
                                                  FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Icon(
                                            hasSelectedTasks
                                                ? Icons.delete_outline
                                                : Icons.select_all,
                                            color: hasSelectedTasks
                                                ? Colors.red
                                                : const Color(
                                                    0xff493477,
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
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
        ],
      ),
    );
  }

  Widget _blurCircle(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.35),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 70,
            spreadRadius: 20,
          ),
        ],
      ),
    );
  }
}

// Liquid Glass Container
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.radius = 20,
    this.opacity = 0.4,
    this.padding = const EdgeInsets.all(12),
  });

  final Widget child;
  final double radius;
  final double opacity;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 18,
          sigmaY: 18,
        ),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(opacity),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: Colors.white.withOpacity(0.8),
              width: 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff7050B5).withOpacity(0.08),
                blurRadius: 18,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

// Task Widget
class TaskWidget extends StatelessWidget {
  TaskWidget({
    super.key,
    required this.task,
    required this.box,
    required this.taskIndex,
  });

  final Task task;
  final Box<Task> box;
  final int taskIndex;

  Color get priorityColor => switch (task.priority) {
        Priority.low => Colors.blue,
        Priority.medium => Colors.orange,
        Priority.high => Colors.red,
      };

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      radius: 20,
      opacity: 0.65,
      padding: EdgeInsets.zero,
      child: Container(
        constraints: const BoxConstraints(
          minHeight: 82,
        ),
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(
              color: priorityColor,
              width: 5,
            ),
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              activeColor: const Color(0xff794CFF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              value: task.isCompleted,
              onChanged: (value) async {
                task.isCompleted = value ?? false;
                await task.save();
              },
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 8,
                ),
                child: Text(
                  task.naem,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    color: const Color(0xff302052),
                    fontWeight: FontWeight.w500,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 