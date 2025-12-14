import 'package:flutter/material.dart';
import 'package:flutter_application_cloned/screens/bottomnav_screen.dart';
// import 'package:flutter_application_cloned/screens/bottomnav_screen.dart';
import 'package:flutter_application_cloned/screens/dashboard_screen.dart';
import 'package:flutter_application_cloned/theme/theme_data.dart';
// import 'package:flutter_application_cloned/screens/dashboard_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Apps for College',
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: const BottomnavScreen(),
    );
  }
}
