
import 'package:flutter/material.dart';
import 'home_screen.dart';
void main() => runApp(const MyApp());// التطبيق يبدأ من هنا
class MyApp extends StatelessWidget {//
  const MyApp({super.key});
// This widget is the root of your application.
  @override
  Widget build(BuildContext context) {// بنرجع MaterialApp
    return MaterialApp(// هنا بنحدد خصائص التطبيق
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,// إزالة الشعار
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),// خلفية داكنة
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),// خلفية داكنة
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),// لون العنوان أبيض
          iconTheme: IconThemeData(color: Colors.white),// لون الأيقونات أبيض
        ),
        cardColor: const Color(0xFF1E1E1E),// لون الكروت داكن
        textTheme: const TextTheme(// لون النصوص أبيض
          bodyMedium: TextStyle(color: Colors.white70),// نص عادي
          bodyLarge: TextStyle(color: Colors.white),// نص كبير
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.teal,// لون الخلفية
          foregroundColor: Colors.white,// لون الأيقونة
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: MaterialStatePropertyAll(Colors.teal),// لون الخلفية
            foregroundColor: MaterialStatePropertyAll(Colors.white),// لون النص
            shape: MaterialStatePropertyAll(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12))),
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.tealAccent),
      ),
      home: const HomeScreen(), // هنا التغيير
    );
  }
}