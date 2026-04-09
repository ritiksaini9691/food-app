import 'package:flutter/material.dart';
import 'package:restaurant/Data/ProductsData.dart';
import 'package:restaurant/Entity/product.dart';
import 'package:restaurant/Screens/Cart.dart';
import 'package:restaurant/Screens/CategoriesPage.dart';
import 'package:restaurant/Screens/Home.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> data = products;
  int index = 0;

  List screens = [
    Home(),
    CategoriesPage(),
    Cart()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Center(child: screens[index]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (int value) {
          index = value;
          setState(() {

          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.fastfood), label: "Food"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart",),
        ],
      ),
    );
  }
}
