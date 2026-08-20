import 'package:flutter/material.dart';
import 'package:module_nine_assignment/screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // theme change function
  // ignore: library_private_types_in_public_api
  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkTheme = false;
  bool get isDarkTheme => _isDarkTheme;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _isDarkTheme ? _darkTheme : _lightTheme,
      home: const HomeScreen(),
    );
  }

  final ThemeData _lightTheme = ThemeData(
    iconTheme: IconThemeData(color: Colors.grey.shade700),

    textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.black87)),

    primaryColor: const Color(0xFF4CAF50),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),

      backgroundColor: Color(0xFF4CAF50),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4CAF50)),
  );

  final ThemeData _darkTheme = ThemeData.dark().copyWith(
    iconTheme: IconThemeData(color: Colors.white),

    textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),

    primaryColor: const Color(0xFF4CAF50),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF4CAF50),
      foregroundColor: Colors.white,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  void toggleTheme() {
    setState(() {
      _isDarkTheme = !_isDarkTheme;
    });
  }
}
