import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_app/page/auth/loginPage.dart';
import 'package:flutter_firebase_app/page/home_screen/homeScreen.dart';

class Splashsarvices {
  

  
  void isLogin(BuildContext context) {
    final auth = FirebaseAuth.instance;
  final user = auth.currentUser;
    Timer(const Duration(seconds: 3), () {
      if(user != null){
        Navigator.push(
          context, MaterialPageRoute(builder: (context) => const HomeScreen()));

      }else{
         Navigator.push(
          context, MaterialPageRoute(builder: (context) => const LoginScreen()));
      }
      
    });
  }

}