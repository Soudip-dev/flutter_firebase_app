import 'package:flutter/material.dart';
import 'package:flutter_firebase_app/firebase_services/splashSarvices.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Splashsarvices splashsarvices =Splashsarvices();
  void initState() {
    splashsarvices.isLogin(context);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.pinkAccent,
        child: Center(
          child: Text("Splash Screen"),
        ),
      ),
    );
  }
}