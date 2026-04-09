import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:restaurant/Screens/SendVeri.dart';
class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();
  UserCredential? userCredential;
  Future<void> login() async {
    try {
      UserCredential userCredential =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: t1.text,
        password: t2.text,
      );

      await userCredential.user!.sendEmailVerification();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SendVeri()),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      String message = "Something went wrong";

      if (e.code == 'email-already-in-use') {
        message = "Email already registered";
      } else if (e.code == 'invalid-email') {
        message = "Invalid email format";
      } else if (e.code == 'weak-password') {
        message = "Incorrect Password";
      } else if (e.code == 'user-not-found') {
        message = "User not found";
      } else if (e.code == 'wrong-password') {
        message = "Incorrect password";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }}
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
              height: 340,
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
                          child: Center(child: Text("Create Your Account",style: TextStyle(fontWeight: FontWeight.bold,fontSize:30,color: Colors.white),))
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
                              hint: Text("Enter User Password",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: Colors.grey.shade600),), border: OutlineInputBorder()),),
                      ),SizedBox(height: 45,),
                      InkWell(
                        onTap: (){

                        },
                        child: Container(
                          width: 300,
                          height: 50,
                          decoration: BoxDecoration(
                              color: Colors.blue.shade800,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Center(child: TextButton(onPressed: (){
                            login();
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>SendVeri()));
                          }, child: Text("Create Account",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 20),))),
                        ),
                      ),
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
