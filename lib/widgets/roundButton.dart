import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback onTap;
  final double hight;
  final double width;
  final Color  color;
  final double fontSize ;
  final FontWeight ? fontWeight;
  final bool loading;
  const RoundButton({
    Key?key,
    required this.onTap,
    this.fontWeight ,
    this.fontSize =20 ,
    this.color = Colors.lightBlue, 
    required this.buttonName, 
    this.hight =50, 
    this.width =150,
    this.loading = false,
    }): super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        height: hight,
        width: width,
        child: Center(
          child: loading ? 
          CircularProgressIndicator(color: Colors.white,strokeWidth: 3,):
           Text(
            buttonName,style: TextStyle(
              color: Colors.white,
              fontSize: fontSize, 
              fontWeight: fontWeight,
              ),
              ),
              ),
      ),
    );
  }
}