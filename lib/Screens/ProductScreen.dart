import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Entity/product.dart';
import 'package:restaurant/Screens/HomeScreen.dart';
import 'package:restaurant/Screens/Cart.dart';
import 'package:restaurant/Services/CartService.dart';
import 'package:restaurant/Services/ProductService.dart';
import 'package:restaurant/Widgets/QtyButton.dart';

class ProductScreen extends StatefulWidget {
  Product? product;

  ProductScreen(Product product) {
    this.product = product;
  }

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<String> categories = [];

  void loadGetCategories() {
    categories = Provider.of<ProductService>(context, listen: false,).getAllCategories();
    setState(() {

    });
  }

  @override
  void initState() {
    loadGetCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Cart()),);
            },
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 25,),
            ),
          ),
          SizedBox(width: 15),
          CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()),);
              },
              icon: Icon(Icons.home, color: Colors.black, size: 25),
            ),
          ),SizedBox(width: 10),
        ],
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
                color: Colors.grey.shade200,
                child: Center(child: Image.asset(widget.product!.getImg())),
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.star, size: 25, color: Colors.red),
                                  Icon(Icons.star, size: 25, color: Colors.red),
                                  Icon(Icons.star, size: 25, color: Colors.red),
                                  Icon(Icons.star, size: 25, color: Colors.red),
                                  Icon(Icons.star, size: 25, color: Colors.grey.shade500,),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text("Rs ${widget.product!.getPrice().toString()}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20,),),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${widget.product!.getName()}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30,),),
                        ],
                      ),
                      Text("${widget.product!.getDescription()}", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.grey.shade700,),),
                      SizedBox(height: 17),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text("Delievrery Time:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20,),),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.timelapse, color: Colors.red),
                              SizedBox(width: 5),
                              Text("30 Minutes", style: TextStyle(fontSize: 15, color: Colors.black,),),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total: Rs ${widget.product!.getPrice().toString()}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18,),),
                          Provider.of<CartService>(context,).isAdded(widget.product!)
                              ? QtyButton(widget.product!)
                              : InkWell(
                            onTap: () {
                              Provider.of<CartService>(context, listen: false,).addCart(widget.product!);
                              setState(() {

                              });
                              },
                            child: Container(
                              width: 110,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                mainAxisAlignment:MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.shopping_cart_outlined, color: Colors.white,),
                                  Text("Add To Cart", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,),),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
