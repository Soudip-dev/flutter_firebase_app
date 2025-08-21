import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_app/page/add_page/addPage.dart';
import 'package:flutter_firebase_app/page/auth/loginPage.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final auth = FirebaseAuth.instance;
  final ref = FirebaseDatabase.instance.ref("post");

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ref.onValue.listen((event) {
      setState(() {
        debugPrint("<<<<<<<<>>>>>>>>>>");
        debugPrint(event.snapshot.value.toString());
        debugPrint("<<<<<<<<>>>>>>>>>>");
      });
    });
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
          Expanded(
            child: StreamBuilder(stream: ref.onValue, builder: (context, snapshot) {
              if(!snapshot.hasData){
                 return CircularProgressIndicator();
              }else{
                Map <dynamic , dynamic> map = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
                List<dynamic> list = [];
                list.clear();
                list = map.values.toList();
                debugPrint("list:>>>>>>>>>>>>>>>>>>>> $list");
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                  return ListTile(
                      textColor: Colors.pinkAccent,   
                    title: Text(list[index]["input"].toString(),style: TextStyle(fontSize: 20),),
                    subtitle: Text(list[index]["id"].toString()),
                  );
                },);
              }
            },)
          ),
          Text("Firebase Animated List"),
          Expanded(
            child: FirebaseAnimatedList(
              defaultChild: Center(child: CircularProgressIndicator(),),
              query: ref, 
              itemBuilder: (context, snapshot, animation, index) {
                return ListTile(  
                      textColor: Colors.teal,   
                  title: Text(snapshot.child("input").value.toString(),style: TextStyle(fontSize: 20),),
                  subtitle: Text(snapshot.child("id").value.toString()),
                );
              },),
          ),
        ],
      ),
    );
  }
}