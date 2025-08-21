import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_app/page/auth/loginPage.dart';
import 'package:flutter_firebase_app/utils/utils.dart';
import 'package:flutter_firebase_app/widgets/commonTextFild.dart';
import 'package:flutter_firebase_app/widgets/roundButton.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  FirebaseAuth _auth = FirebaseAuth.instance;
  final _formKey = GlobalKey<FormState>(); // Create a formKey
  final emailController = TextEditingController();
  final passwordController = TextEditingController(); 
  SizedBox _specer([double hight =20]) => SizedBox(height: hight,);
  bool loading = false;
  void signupFun(){
      setState(() {
                      loading = true;
                    });
                    String email = emailController.text.toString();
                    String password = passwordController.text.toString();
                    _auth.createUserWithEmailAndPassword(
                      email: email, 
                      password: password
                      ).then((value){
                        setState(() {
                          loading = false;
                        });

                      }).onError((err , stackTrace){
                           Utils.toastMessage(
                            msg: err.toString(),  
                            bgColor: Colors.redAccent.shade400, 
                           textColor: Colors.black
                           )  ;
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
    return Scaffold(
      appBar: AppBar(
        title: Text("Signup Page"),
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
                  buttonName: "Signup",onTap: () async {
                  if(_formKey.currentState!.validate()){
                     signupFun();
                     
                      emailController.clear();
                    passwordController.clear();
                  }
                },),
                _specer(45),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  Text("Already have an account?"),
                  TextButton(onPressed: (){
                    Navigator.push(context,
                     MaterialPageRoute(
                      builder: (context) => LoginScreen(),),
                     );
                  }, child: Text("Login",),)
                ],),
               
            
              ],
            ),
          ),
        ),

      ),
    );
  }
}