import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Entity/product.dart';
import 'package:restaurant/Screens/ProductScreen.dart';
import 'package:restaurant/Services/CartService.dart';
import 'package:restaurant/Services/FavouriteService.dart';
import 'package:restaurant/Services/ProductService.dart';
import 'package:restaurant/Widgets/QtyButton.dart';

class Categories extends StatefulWidget {
  String category = "";

  Categories(category) {
    this.category = category;
  }

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  List<Product> product = [];

  void loadAllProductByCategory() {
    product = Provider.of<ProductService>(context, listen: false,).getAllProductByCategory(widget.category);
    setState(() {

    });
  }
  @override
  void initState() {
    loadAllProductByCategory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        title: Text("${widget.category}", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
      ),
      body: ListView.builder(
        itemCount: product.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: () => Navigator.push(context,MaterialPageRoute(builder: (context) => ProductScreen(product[index]),),),
            child: Card(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                height: 130,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Image.asset("${product[index].getImg()}", height: 150,),
                    ),
                    Expanded(
                      flex: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("${product[index].getName()}", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                                    Text("${product[index].getDescription()}", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700, fontSize: 18,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                                    Row(
                                      children: [
                                        Icon(Icons.star, color: Colors.red, size: 19,),
                                        Icon(Icons.star, color: Colors.red, size: 19,),
                                        Icon(Icons.star, color: Colors.red, size: 19,),
                                        Icon(Icons.star, color: Colors.red, size: 19,),
                                        Icon(Icons.star, color: Colors.grey.shade500, size: 19,),
                                      ],
                                    ),
                                    Text("Rs ${product[index].getPrice()}", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19,)),
                                  ],
                                ),
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Provider.of<FavouriteService>(context,).isAdded(product[index])
                                      ? IconButton(
                                          onPressed: () {
                                            Provider.of<FavouriteService>(context, listen: false,).removeFromFavourites(product[index],);
                                          },
                                      icon: Icon(Icons.favorite, color: Colors.red,),)
                                      : IconButton(
                                          onPressed: () {
                                            Provider.of<FavouriteService>(context, listen: false,).addToFavourite(product[index]);
                                          },
                                    icon: Icon(Icons.favorite_border, color: Colors.red,),
                                  ),
                                  Provider.of<CartService>(context,).isAdded(product[index])? QtyButton(product[index]):
                                  InkWell(
                                    onTap: () {
                                      Provider.of<CartService>(context, listen: false,).addCart(product[index]);
                                      setState(() {

                                      });
                                      },
                                    child: Container(
                                      width: 110,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.circular(15),),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.shopping_cart_outlined, color: Colors.white,),
                                          Text("Add To Cart", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,),),
                                        ],
                                      ),
                                    ),
                                  ),],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
