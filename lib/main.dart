import 'package:flutter/material.dart';
import 'package:islami/screens/main_layout.dart';
import 'package:islami/utils/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "islami",
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.mainLayOut,
      routes: {
         AppRoutes.mainLayOut:(_) => MainLayout()

      },
    );
  }
}
