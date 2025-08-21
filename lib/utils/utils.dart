import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Utils {
   
 static   toastMessage({
    required String msg,
    
    required Color bgColor,
  required Color textColor}){
    Fluttertoast.showToast(
      msg: msg,
      // toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 3,
      backgroundColor:bgColor,
      textColor:textColor,
      fontSize: 16.0
    );
  
  }

}