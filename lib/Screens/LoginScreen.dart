import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:restaurant/Screens/CreateAccount.dart';
import 'package:restaurant/Screens/SendVeri.dart';
import 'package:restaurant/Screens/UserScreen.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();
  UserCredential? userCredential;
  Future<void> login() async
  {
    UserCredential userCredential=await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: t1.text, password: t2.text);
    if(userCredential.user!.emailVerified)
      {
        print("user verified");
        userCredential.user!.reload();
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => UserScreen()));

      }
    else
      {
        print("user not verified");
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SendVeri()));
      }


  }
  bool pass=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue.shade100,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.lightBlue.shade100,Colors.grey.shade100,],
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter
          )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 340,
              height: 400,
              child: Card(
                color: Colors.white,
                child: Column(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                      ),
                      child: Center(child: Text("Access Your Account",style: TextStyle(fontWeight: FontWeight.bold,fontSize:30,color: Colors.white),))
                    ),SizedBox(height: 50,),
                    SizedBox(
                      width: 300,
                      height: 50,
                      child: TextField(
                        controller: t1,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email_outlined,size: 25,color: Colors.blue.shade800,),
                            hint: Text("Enter User Gmail",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: Colors.grey.shade600),),
                            border: OutlineInputBorder()),
                      ),
                    ),
                    SizedBox(height: 12,),
                    SizedBox(
                      width: 300,
                      height: 50,
                      child: TextField(
                        obscureText: pass,
                        controller: t2,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.password,size: 25,color: Colors.blue.shade800,),
                            suffixIcon: IconButton(onPressed: (){
                              setState(() {
                                pass=!pass;
                              });
                            }, icon: pass?Icon(Icons.remove_red_eye_sharp):Icon(Icons.visibility_off_outlined)),
                            hint: Text("Enter User Password",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: Colors.grey.shade600),),
                            border: OutlineInputBorder()),
                      ),
                    ),
                    SizedBox(height: 45,),
                    InkWell(
                      onTap: (){
                        login();
                      },
                      child: Container(
                        width: 300,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade800,
                          borderRadius: BorderRadius.circular(5)
                        ),
                        child: Center(child: Text("login",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 20),)),
                      ),
                    ),
                    SizedBox(height: 20,),
                    TextButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAccount()));
                    }, child: Text("Create Account",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),))
                  ]
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
