import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sql_authapp/controller/auth_controller.dart';
import 'package:sql_authapp/repositories/auth_repository.dart';

import 'package:sql_authapp/view/screens/splash_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthController(repository: AuthRepository()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SQLite Login App',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const SplashScreen(),
    );
  }
}
