import 'package:flutter/material.dart';
import 'package:restaurant/Screens/HomeScreen.dart';
class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            Container(
              width: 310,
              height: 300,
              child: Image.asset("assets/images/order1.png"),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: 450,
                height: 250,
                child: Card(
                  color: Colors.grey.shade100,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("Order Placed Successfully!",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                      Text("Your order has been confirmed",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      Container(
                        height: 35,
                        decoration: BoxDecoration(color: Colors.grey.shade300,borderRadius: BorderRadius.all(Radius.circular(12))),
                        child: TextButton.icon(onPressed: (){
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
                        }, label: Text("Back to home screen",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),icon: Icon(Icons.logout,fontWeight: FontWeight.bold,size: 22,),),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
