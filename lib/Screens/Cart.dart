import 'package:flutter/material.dart';
import 'package:restaurant/Widgets/CartItem.dart';
import 'package:restaurant/Widgets/Favourites.dart';

class Cart extends StatefulWidget {

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: DefaultTabController(
          length: 2,
          child: Scaffold(
            body: Column(
              children: [
                Container(
                  child: TabBar(
                    tabs: [
                      Tab(
                        child: Text("Cart Item", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold,)),
                      ),
                      Tab(
                        child: Text("Favourites", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15,)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(children: [CartItem(), Favourites()]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
