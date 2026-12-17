import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todo/data.dart';
import 'package:todo/home_screen.dart';

const String taskBoxName = 'tasks';
void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(PriorityAdapter());
  await Hive.openBox<Task>(taskBoxName);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryTextColor = Color(0xff1D2830);
    final secondaryTextColor = Color(0xffAFBED0);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: Color.fromARGB(255, 76, 127, 255),
          primaryContainer: Color(0xff5C0AFF),
          background: Color(0xffF3F5F8),
          onSurface: primaryTextColor,
          onBackground: secondaryTextColor,
        ),
      ),

      home: HomeScreen(),
    );
  }
}


