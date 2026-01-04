import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  SplashScreen({required this.toggleTheme});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(toggleTheme: widget.toggleTheme),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade900, Colors.blue.shade700],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.gavel, size: 100, color: Colors.white)
                    .animate()
                    .fadeIn(duration: 1500.ms)
                    .scaleXY(
                      begin: 0.5,
                      end: 1.0,
                      duration: 1500.ms,
                    ),
              ),
              SizedBox(height: 30),
              Text(
                'نظام إدارة أعمال المحامي',
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Cairo'),
              ).animate().fadeIn(duration: 2000.ms),
              SizedBox(height: 10),
              Text(
                'إدارة قضاياك وعملائك بكل سهولة',
                style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.8),
                    fontFamily: 'Tajawal'),
              ).animate().fadeIn(duration: 2500.ms),
              SizedBox(height: 50),
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                strokeWidth: 3,
              ).animate().fadeIn(duration: 3000.ms),
            ],
          ),
        ),
      ),
    );
  }
}
