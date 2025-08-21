import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import 'package:flutter/material.dart';
import 'package:flutter_firebase_app/page/add_page/addPage.dart';
import 'package:flutter_firebase_app/page/auth/loginPage.dart';
import 'package:flutter_firebase_app/utils/utils.dart';
import 'package:flutter_firebase_app/widgets/dialogBox.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final auth = FirebaseAuth.instance;
  final ref = FirebaseDatabase.instance.ref("post");
  final searchFilter = TextEditingController();
  final editController = TextEditingController();
  bool loading = false;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ref.onValue.listen((event) {
      setState(() {
        debugPrint("<<<<<<<<init>>>>>>>>>>");
        debugPrint(event.snapshot.value.toString());
        debugPrint("<<<<<<<<init>>>>>>>>>>");
      });
    });
  }

  Future<void > showMyDialog(BuildContext context,{required String title, required String input, required String id}) async{
     editController.text = input;
    
  return showDialog(context: context, builder: (context) {
    return AlertDialog(
      title: Text(title),
      content: Container(
        // height: 200,
        // width: 200,
        // color: Colors.amber,
        child: title == "Delete"? Text("Are you sure to Delete"): TextField(
          controller: editController,
          decoration: InputDecoration(

          ),
        ),
      ),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("Cancel")),
        TextButton(onPressed: (){
          Navigator.pop(context);
          if(title == "Delete"){
            setState(() {
              loading = true;
            });
            ref.child(id).remove().then((value){
                          setState(() {
                            loading = false;
                          });
                          Utils.toastMessage(msg: "Deleted Successfully", bgColor: Colors.greenAccent.shade200, textColor: Colors.white  );
                          }).onError((err, stackTrace){
                           Utils.toastMessage(msg: err.toString(), bgColor: Colors.redAccent.shade200, textColor: Colors.white  );
                           setState(() {
                            loading = false;
                           });

                          });

          }else{
            setState(() {
              loading = true;
            });
            ref.child(id).update({
              "input": editController.text.toString()
            }).then((value){
                          Utils.toastMessage(msg: "Updated Successfully", bgColor: Colors.greenAccent.shade200, textColor: Colors.white  );
                          setState(() {
                            loading = false;
                          });
                          }).onError((err, stackTrace){
                           Utils.toastMessage(msg: err.toString(), bgColor: Colors.redAccent.shade200, textColor: Colors.white  );
                            setState(() {
                            loading = false;
                          });
                          });

          }
        }, child:
         title == "Delete" ? loading ? CircularProgressIndicator() : Text("Delete") : loading ? CircularProgressIndicator() : Text("Update"))
      ],
    );
  },);
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: (){
            auth.signOut();
            Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
          }, icon: Icon(Icons.logout))
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddPage(),));
      },child: Icon(Icons.add),),
      body: Column(
        children: [
          Text("Stream Builder operation"),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextFormField(
              controller: searchFilter,
              onChanged: (value) {
                setState(() {
                  
                });
              },
              decoration: InputDecoration(
                hintText: "Search",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder(stream: ref.onValue, builder: (context, snapshot) {
              if(!snapshot.hasData || snapshot.hasError || snapshot.data == null || snapshot.data!.snapshot.value == null){
                return Center(child: Text("No Data Found"),);
              }else if(snapshot.connectionState == ConnectionState.waiting){
                 return Center(child: SizedBox(height: 50,width: 50,child: CircularProgressIndicator(),),);
              }else{
                Map   map = snapshot.data!.snapshot.value as Map ;
                
                List<dynamic> list = [];
                list.clear();
                list = map.values.toList();
                
                if(list.isEmpty ){
                  return Center(child: Text("No Data Found"),);
                }
                
                else{
                  return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final title =list[index]["input"].toString();
                    if(searchFilter.text.isEmpty){
                       return ListTile(
                      textColor: Colors.pinkAccent,   
                    title: Text(list[index]["input"].toString(),style: TextStyle(fontSize: 20),),
                    subtitle: Text(list[index]["id"].toString()),
                    trailing: PopupMenuButton(

                      icon: Icon(Icons.more_vert),

                      itemBuilder: (context) => [
                      PopupMenuItem(child: ListTile(
                        onTap: () {
                          print("taped");
                          Navigator.pop(context);
                          showMyDialog(context,title: "update",input: list[index]["input"].toString(),id: list[index]["id"].toString());
                        },
                        title:  Text("Edit"),leading:  Icon(Icons.edit),)),
                      PopupMenuItem(child: ListTile(
                        onTap: (){
                          print("taped");
                          Navigator.pop(context);
                          showMyDialog(context,title: "Delete", input: list[index]["input"].toString(),id: list[index]["id"].toString() );
                        },
                        title: Text("Delete"),leading:  Icon(Icons.delete,color: Colors.red,),))
                    ],),
                  );
                    }else if(title.toLowerCase().contains(searchFilter.text.toLowerCase())){
                     return ListTile(
                      textColor: Colors.pinkAccent,   
                    title: Text(list[index]["input"].toString(),style: TextStyle(fontSize: 20),),
                    subtitle: Text(list[index]["id"].toString()),
                    trailing: PopupMenuButton(

                      icon: Icon(Icons.more_vert),

                      itemBuilder: (context) => [
                      PopupMenuItem(child: ListTile(
                        onTap: () {
                          print("taped");
                          Navigator.pop(context);
                          showMyDialog(context,title: "update",input: list[index]["input"].toString(),id: list[index]["id"].toString());
                        },
                        title:  Text("Edit"),leading:  Icon(Icons.edit),)),
                      PopupMenuItem(child: ListTile(
                        onTap: (){
                          print("taped");
                          Navigator.pop(context);
                          showMyDialog(context,title: "Delete", input: list[index]["input"].toString(),id: list[index]["id"].toString() );
                        },
                        title: Text("Delete"),leading:  Icon(Icons.delete,color: Colors.red,),))
                    ],),
                  );

                    }else{
                      return SizedBox();
                    }

                 
                },);
                }
              }
            },)
          ),
          // Text("Firebase Animated List"),
          // Expanded(
          //   child: FirebaseAnimatedList(
          //     defaultChild: Center(child: CircularProgressIndicator(),),
          //     query: ref, 
          //     itemBuilder: (context, snapshot, animation, index) {
          //       return ListTile(  
          //             textColor: Colors.teal,   
          //         title: Text(snapshot.child("input").value.toString(),style: TextStyle(fontSize: 20),),
          //         subtitle: Text(snapshot.child("id").value.toString()),
          //       );
          //     },),
          // ),
        ],
      ),
    );
  }
}