import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:sql_authapp/view/screens/login_screen.dart';
import 'package:provider/provider.dart';
import 'package:sql_authapp/controller/auth_controller.dart';
import 'package:sql_authapp/view/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final auth = context.read<AuthController>();
    //load the login state
    await auth.loadLoginState();

    if (!mounted) return;

    Timer(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              auth.isLoggedIn ? const HomeScreen() : const LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade300, Colors.blueAccent],
            begin: AlignmentGeometry.topStart,
            end: AlignmentGeometry.bottomEnd,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Login System",
              style: GoogleFonts.getFont(
                'Nunito Sans',
                fontWeight: FontWeight.w600,
                color: Colors.white,
                fontSize: 25,
                letterSpacing: 0.2,
              ),
            ),
            Lottie.asset('assets/animation/Success.json'),
          ],
        ),
      ),
    );
  }
}
