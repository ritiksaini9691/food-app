import 'package:flutter/material.dart';
import 'package:restaurant/Screens/HomeScreen.dart';
import 'package:restaurant/Screens/LoginScreen.dart';
class SendVeri extends StatefulWidget {
  const SendVeri({super.key});

  @override
  State<SendVeri> createState() => _SendVeriState();
}

class _SendVeriState extends State<SendVeri> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  Container(
                    width: 400,
                    height: 400,
                    child: Image.asset("assets/images/sendVerification.jpg"),
                  ),
                  Text("Your Account has been successfully created and",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                  Text("confirmation mail has been send to your registered",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                  Text(" email address, please verify your account.",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                ],
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
            }, child: Text("Click to login again"))
          ],
        ),
      ),
    );
  }
}
