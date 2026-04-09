import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Entity/product.dart';
import 'package:restaurant/Screens/CategoriesPage.dart';
import 'package:restaurant/Screens/Login.dart';
import 'package:restaurant/Services/CartService.dart';
import 'package:restaurant/Widgets/productCard.dart';

class CartItem extends StatefulWidget {
  const CartItem({super.key});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  List<Product> cart = [];

  void loadCart() {
    cart = Provider.of<CartService>(context, listen: false).getAllCart();
  }

  @override
  void initState() {
    loadCart();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height *0.73,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  cart.isEmpty
                      ? SizedBox(
                          height: MediaQuery.of(context).size.height,
                          child: Center(
                            child: Column(
                              children: [
                                Container(
                                  width: 300,
                                  height: 300,
                                  child: Image.asset("assets/images/Cart_image.png",),
                                ),SizedBox(height: 12,),
                                Text("No Cart Items", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,),),
                                SizedBox(height: 30,),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(Radius.circular(12),),
                                  ),
                                  child: Container(
                                    width: 150,
                                    height: 35,
                                    child: TextButton(
                                      onPressed: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => CategoriesPage(),),);
                                      },
                                      child: Text("Add To Cart", style: TextStyle(fontWeight: FontWeight.bold,),),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : Column(
                          children: [
                            ...cart.map((item) => Card(
                              color: Colors.white,
                              child: ProductCard(item),
                            ),).toList(),
                          ]
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height *0.10,
            color: Colors.yellow,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total Rs ${Provider.of<CartService>(context).getTotal().toString()}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30)),
                   ElevatedButton(onPressed: (){
                     Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                     //Provider.of<CartService>(context,listen: false).placeOrder();
                   }, child: Text("Place Order",style: TextStyle(fontWeight: FontWeight.bold),))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
