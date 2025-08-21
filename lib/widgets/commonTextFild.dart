import 'package:flutter/material.dart';

class CommonTextfild extends StatelessWidget {
  
  final TextEditingController controllerName;
  final String hintText;
  final String helperText;
  final bool obsecureText;
  final Icon ? icon;
  final String? Function(String?)? validator;
  
   CommonTextfild({Key?key, required this.validator,this.icon,this.obsecureText =false ,this.helperText="",required this.controllerName, required this.hintText}):super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obsecureText,
      validator:validator,
      // maxLines: 5,
      // minLines: 1,
      decoration: InputDecoration(
      prefixIcon: icon,
        helperText: helperText,
        hintText: hintText,
        
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          ),
          ),
        
      controller: controllerName ,

    );
  }
}