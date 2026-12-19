import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todo/data.dart';
import 'package:todo/home_screen.dart';

const String taskBoxName = 'tasks';
void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(PriorityAdapter());
  await Hive.openBox<Task>(taskBoxName);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light, // Android
      statusBarBrightness: Brightness.dark, // iOS
    ),
  );
  runApp(const MyApp());
}

const Color primayColor = Color(0xff794CFF);
const Color primaryContainerColor = Color(0xff5C0AFF);
const secondaryTextColor = Color(0xffAFBED0);
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryTextColor = Color(0xff1D2830);
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Color(0xff794CFF),
        ),
        // inputDecorationTheme: InputDecorationTheme(
        //   labelStyle: TextStyle(
        //     color: secondaryTextColor,
        //     iconColor: secondaryTextColor,
        //     ),
        // ),
        colorScheme: ColorScheme.light(
          primary: primayColor,
          primaryContainer: Color(0xff5C0AFF),
          background: Color(0xffF3F5F8),
          onSurface: primaryTextColor,
          onBackground: secondaryTextColor,
          secondary: primayColor,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xff794CFF),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),

      home: HomeScreen(),
    );
  }
}
