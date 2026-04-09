import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Screens/HomeScreen.dart';
import 'package:restaurant/Screens/SuccessScreen.dart';
import 'package:restaurant/Services/CartService.dart';
class UserScreen extends StatefulWidget {

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();
  TextEditingController t3=new TextEditingController();

  int index=0;

  void logOut()
  {
    FirebaseAuth.instance.signOut();
    Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
  }

  void addUser()
  {
    FirebaseFirestore db=FirebaseFirestore.instance;
    db.collection("restraunt").add({
      "name":t1.text,
      "number":t2.text,
      "address":t3.text,
      "orders":Provider.of<CartService>(context,listen: false).cart.map((item)=>item.toMap()).toList(),
      "status":"pending"
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("User Screen",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
        actions: [
          TextButton.icon(onPressed: (){
            logOut();
          }, label: Text("LogOut",style: TextStyle(fontSize: 17,color: Colors.white,fontWeight: FontWeight.bold),),icon: Icon(Icons.logout,color: Colors.white,size: 20,),)
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(8),
        child: Column(
          children: [
            TextField(
              controller: t1,decoration: InputDecoration(label:Text("Enter Name",style: TextStyle(color: Colors.grey.shade600,fontWeight: FontWeight.bold)),border: OutlineInputBorder()),
            ),SizedBox(height: 8,),
            TextField(
              controller: t2,decoration: InputDecoration(label:Text("Mobile number",style: TextStyle(color: Colors.grey.shade600,fontWeight: FontWeight.bold)),border: OutlineInputBorder()),
            ),SizedBox(height: 8,),
            TextField(
              controller: t3,decoration: InputDecoration(label:Text("Address",style: TextStyle(color: Colors.grey.shade600,fontWeight: FontWeight.bold),),border: OutlineInputBorder()),
            ),SizedBox(height: 60,),
            SizedBox(
              width: 150,
              height: 35,
              child: ElevatedButton(onPressed: (){
                addUser();
                Navigator.push(context, MaterialPageRoute(builder: (context)=>SuccessScreen()));
                Provider.of<CartService>(context,listen: false).clearCart();
              }, child: Text("Save",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
            ),
          ],
        ),
      ),
    );
  }
}
