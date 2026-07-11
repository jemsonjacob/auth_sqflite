import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:sql_authapp/controller/auth_controller.dart';
import 'package:sql_authapp/view/screens/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = context.watch<AuthController>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Home"),
        actions: [
          Consumer<AuthController>(
            builder: (context, provider, child) => IconButton(
              onPressed: () {
                provider.logout();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              icon: Icon(Icons.logout_outlined),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
              const SizedBox(height: 24),
              Text(
                "Welcome ${authController.currentUser!.username.toString()}",
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 8),

              // Text(user?.email ?? 'Email not available'),
            ],
          ),
        ),
      ),
    );
  }
}
