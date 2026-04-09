import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

// quản lý theme toàn app
ValueNotifier<ThemeMode> themeNotifier =
ValueNotifier(ThemeMode.light);

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeNotifier,
      builder: (context, ThemeMode currentMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Shop App',

          themeMode: currentMode,

          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.indigo,
          ),

          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.indigo,
          ),

          home: WelcomeScreen(),
        );
      },
    );
  }
}