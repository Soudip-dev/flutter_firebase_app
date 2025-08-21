import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_firebase_app/page/auth/signupPage.dart';
import 'package:flutter_firebase_app/page/home_screen/homeScreen.dart';
import 'package:flutter_firebase_app/utils/utils.dart';
import 'package:flutter_firebase_app/widgets/commonTextFild.dart';
import 'package:flutter_firebase_app/widgets/roundButton.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>(); // Create a formKey
  final emailController = TextEditingController();
  final passwordController = TextEditingController(); 
  SizedBox _specer([double hight =20]) => SizedBox(height: hight,);
  FirebaseAuth _auth = FirebaseAuth.instance;
  bool loading = false;
 void loginFun({required BuildContext context}){
  print("Login fun called");
    setState(() {
      loading = true;
    });
    String email = emailController.text.toString();
    String password = passwordController.text.toString();
    _auth.signInWithEmailAndPassword(
      email: email, 
      password: password
      ).then((value){
        setState(() {
          loading = false;
        });
        Utils.toastMessage(msg: value.user!.email.toString(), bgColor: Colors.green, textColor: Colors.black);
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
      }).onError((err , stackTrace){
        Utils.toastMessage(msg: "${err.toString() } + ${stackTrace.toString()}", 
        bgColor: Colors.redAccent.shade400,
         textColor: Colors.black );
        setState(() {
          loading = false;
        });

      });
 }

 dispose(){
  emailController.dispose();
  passwordController.dispose();
  super.dispose();
 }


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async{
        SystemNavigator.pop();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          // backgroundColor: Theme.of(context).primaryColor,
          automaticallyImplyLeading: false,
           title: Text("Login Screen"),
           centerTitle: true,
        ),
        body: Container(
          width: MediaQuery.of(context).size.width * 1,
          color: Colors.amber.shade100,
          child: 
      
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  
                  CommonTextfild(
                    icon: Icon(Icons.email),
                    controllerName: emailController,
                    hintText: "Enter Email",
                    // helperText: "soudip@gmail.com",
                    validator: (value) {
                    if(value!.isEmpty){
                      return "Enter Valid Email";
                    }
                    if(!value.contains("@")){
                      return "Enter Valid Email";
                    }
                  },
                    ),
                  // spacer(),
                  _specer(),
                  CommonTextfild(
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Enter Valid Password";
                    }
                    
      
                  },
                  icon: Icon(Icons.lock),
                    
                    controllerName: passwordController,
                    hintText: "Enter Password",
                    // helperText: "Xyz@123",
                    obsecureText: true,
                  ),
                  _specer(45),
                  RoundButton(
                    loading: loading,
                  buttonName: "Login",onTap: () {
                      Utils.toastMessage(msg: "This is toast message", 
        bgColor: Colors.green,
         textColor: Colors.white );
                    if(_formKey.currentState!.validate()){
                      loginFun(context: context);
                      emailController.clear();
                    passwordController.clear();
                    };
                  },),
                  _specer(45),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Text("Don't have an account? "),
                    TextButton(onPressed: (){
                      Navigator.push(context,
                       MaterialPageRoute(
                        builder: (context) => SignupPage(),)
                       );
                    }, child: Text("Sign Up",))
                  ],)
              
                ],
              ),
            ),
          ),
       
        )
      ),
    );
  }

  
}