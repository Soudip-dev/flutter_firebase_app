import 'dart:math';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_app/utils/utils.dart';
import 'package:flutter_firebase_app/widgets/commonTextFild.dart';
import 'package:flutter_firebase_app/widgets/roundButton.dart';

class AddPage extends StatefulWidget {
   AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  SizedBox _specer([double hight =20]) => SizedBox(height: hight,);

  bool loading = false;

  final database =FirebaseDatabase.instance.ref("post");

  final noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Page"),
        centerTitle: true,
      ),
      body: Container(
          width: MediaQuery.of(context).size.width * 1,
          color: Colors.amber.shade100,
          child: 
      
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
              
                _specer(),
                TextField(
                  maxLines: 5,
                  controller: noteController,

                  decoration: InputDecoration(
                    hintText: "What's on your mind?",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
                  ),
                ),
                _specer(35),

                RoundButton(
                  loading: loading,
                  onTap: (){
                    setState(() {
                      loading = true;
                    });
                  database.child(DateTime.now().millisecondsSinceEpoch.toString()).set({
                    "id":DateTime.now().millisecondsSinceEpoch.toString(),
                    "input": noteController.text.toString()
                  }).then((value) {
                    Utils.toastMessage(msg: "your Data saved", bgColor: Colors.greenAccent.shade200, textColor: Colors.white);
                    noteController.clear();
                    setState(() {
                      loading = false;
                    });
                    Navigator.pop(context);
                  }).onError( (err, stackTrace){
                    Utils.toastMessage(msg: err.toString(), bgColor: Colors.redAccent.shade200, textColor: Colors.white);
                    setState(() {
                      loading = false;
                    });
                    
                  }    );
                     
                },
                 buttonName: "Submit",
                )
                
              ],
            ),
          ),
       
        )
    );
  }
}