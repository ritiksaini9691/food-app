import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Entity/product.dart';
import 'package:restaurant/Screens/CategoriesProduct.dart';
import 'package:restaurant/Screens/CategoriesPage.dart';
import 'package:restaurant/Screens/ProductScreen.dart';
import 'package:restaurant/Services/FavouriteService.dart';
import 'package:restaurant/Services/ProductService.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController t1 = new TextEditingController();
  List<String> categories = [];

  void loadCategories() {
    categories = Provider.of<ProductService>(context, listen: false,).getAllCategories();
    setState(() {

    });
  }
  List<Product> product = [];

  void getProduct() {
    product = Provider.of<ProductService>(context, listen: false,).getAllProduct();
    setState(() {

    });
  }

  @override
  void initState() {
    loadCategories();
    getProduct();
    super.initState();
  }

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Restaurant", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 45),),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  height: 45,
                  decoration: BoxDecoration(
                    border: BoxBorder.all(color: Colors.black, width: 1),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextField(
                    controller: t1,
                    decoration: InputDecoration(hintText: "What would you like to have?",
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.red,
                        size: 30,),
                      suffixIcon: Icon(
                        Icons.filter_list,
                        color: Colors.red,
                        size: 30,
                      ),border: InputBorder.none,
                      ),
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Categories", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20,)),
                    Card(
                      color: Colors.white,
                      child: Container(
                        height: 30,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(context,MaterialPageRoute(builder: (context) => CategoriesPage(),),);
                          },
                          child: Text("View All",style: TextStyle(fontWeight: FontWeight.bold),),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories
                        .map((item) => InkWell(
                            onTap: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context) => Categories(item),),);
                            },
                      child: Card(
                        color: Colors.white,
                        child: Container(
                          width: 100,
                          height: 50,
                          child: Center(
                                  child: Text("${item}", style: TextStyle(fontWeight: FontWeight.bold,),),
                                ),
                        ),
                      ),
                    ),
                    ).toList(),
                  ),
                ),
                SizedBox(height: 12),
                Text("Popular",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Card(
                        color: Colors.white,
                        child: InkWell(
                          onTap: () {
                            Product product = new Product({
                              "id": 29,
                              "name": "Chocolate Cake",
                              "price": 199,
                              "img": "assets/images/Chocolate_Cake.png",
                              "description": "Chocolate layered",
                              "category": "Dessert",
                              "rating": 4.3,
                            });
                            Navigator.push(context, MaterialPageRoute(builder: (context) => ProductScreen(product),));
                            },
                          child: Container(
                            width: 130,
                            height: 190,
                            child: Column(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    child: Image.asset("assets/images/Chocolate_Cake.png",),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Container(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Chocolate Cake", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16,),),
                                          Text("Chocolate layered Cake", style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.bold, fontSize: 12,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text("Rs 199", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 16,),),
                                              Builder(
                                                  builder: (context){
                                                    Product product=new Product({
                                                      "id": 29,
                                                      "name": "Chocolate Cake",
                                                      "price": 199,
                                                      "img": "assets/images/Chocolate_Cake.png",
                                                      "description": "Chocolate layered Cake",
                                                      "category": "Dessert",
                                                      "rating": 4.3,
                                                    });
                                                    return Provider.of<FavouriteService>(context).isAdded(product)?
                                                    IconButton(onPressed: (){
                                                      Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                                    }, icon: Icon(Icons.favorite,color: Colors.red,)):
                                                        IconButton(onPressed: (){
                                                          Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                                        }, icon: Icon(Icons.favorite_border_outlined,color: Colors.red,));
                                                  }
                                              )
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
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        child: InkWell(
                          onTap: () {
                            Product product = new Product({
                              "id": 51,
                              "name": "Kadhai Paneer",
                              "price": 269,
                              "category": "Indian",
                              "description": "Spicy paneer dish",
                              "rating": 4.6,
                              "img": "assets/images/Kadhai_Paneer.png",
                            });
                            Navigator.push(context,MaterialPageRoute(builder: (context) => ProductScreen(product),));
                            },
                          child: Container(
                            width: 130,
                            height: 190,
                            child: Column(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    child: Image.asset("assets/images/Kadhai_Paneer.png",),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Container(
                                      child: Column(
                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        children: [
                                          Text("Kadhai Paneer",style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16,),),
                                          Text("Spicy paneer dish", style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.bold, fontSize: 12,),),
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text("Rs 269", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 16,),),
                                              Builder(
                                                  builder:(context){
                                                    Product product=new Product({
                                                      "id": 51,
                                                      "name": "Kadhai Paneer",
                                                      "price": 269,
                                                      "category": "Indian",
                                                      "description": "Spicy paneer dish",
                                                      "rating": 4.6,
                                                      "img": "assets/images/Kadhai_Paneer.png",
                                                    });
                                                    return Provider.of<FavouriteService>(context).isAdded(product)?
                                                     IconButton(onPressed: (){
                                                      Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                                    }, icon: Icon(Icons.favorite_outlined,color: Colors.red,)):
                                                        IconButton(onPressed: (){
                                                          Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                                        }, icon: Icon(Icons.favorite_outline,color: Colors.red,));
                                                  }
                                              )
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
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        child: InkWell(
                          onTap: () {
                            Product product = new Product({
                              "id": 2,
                              "name": "Farm House Pizza",
                              "price": 299,
                              "category": "Pizza",
                              "description": "Veg loaded pizza",
                              "rating": 4.4,
                              "img": "assets/images/FarmhousePizza.png",
                            });
                            Navigator.push(context, MaterialPageRoute(builder: (context) => ProductScreen(product),),);
                          },
                          child: Container(
                            width: 130,
                            height: 190,
                            child: Column(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    child: Image.asset("assets/images/FarmhousePizza.png",),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Container(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Farm House Pizza", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                                          Text("Veg loaded pizza", style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.bold, fontSize: 12,),),
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text("Rs 299",
                                                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 16,),),
                                              Builder(
                                                  builder:(context){
                                                    Product product=new Product({
                                                      "id": 2,
                                                      "name": "Farm House Pizza",
                                                      "price": 299,
                                                      "category": "Pizza",
                                                      "description": "Veg loaded pizza",
                                                      "rating": 4.4,
                                                      "img": "assets/images/FarmhousePizza.png",
                                                    });
                                                    return Provider.of<FavouriteService>(context).isAdded(product)?
                                                    IconButton(onPressed: (){
                                                      Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                                    }, icon: Icon(Icons.favorite_outlined,color: Colors.red,)):
                                                    IconButton(onPressed: (){
                                                      Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                                    }, icon: Icon(Icons.favorite_outline,color: Colors.red,));
                                                  }
                                              )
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
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        child: InkWell(
                          onTap: () {
                            Product product = new Product({
                              "id": 7,
                              "name": "Paneer Burger",
                              "price": 170,
                              "category": "Burger",
                              "description": "Paneer patty burger",
                              "rating": 4.5,
                              "img": "assets/images/Paneer_Burger.png",
                            });
                            Navigator.push(context,MaterialPageRoute(builder: (context) => ProductScreen(product),),);
                          },
                          child: Container(
                            width: 130,
                            height: 190,
                            child: Column(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    child: Image.asset("assets/images/Paneer_Burger.png",),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Container(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Paneer Burger", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16,),),
                                          Text("Paneer patty burger", style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.bold, fontSize: 12,),),
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text("Rs 179",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 16,),),
                                              Builder(
                                                  builder:(context){
                                                    Product product=new Product({
                                                      "id": 7,
                                                      "name": "Paneer Burger",
                                                      "price": 170,
                                                      "category": "Burger",
                                                      "description": "Paneer patty burger",
                                                      "rating": 4.5,
                                                      "img": "assets/images/Paneer_Burger.png",
                                                    });
                                                    return Provider.of<FavouriteService>(context).isAdded(product)?
                                                    IconButton(onPressed: (){
                                                      Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                                    }, icon: Icon(Icons.favorite_outlined,color: Colors.red,)):
                                                    IconButton(onPressed: (){
                                                      Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                                    }, icon: Icon(Icons.favorite_outline,color: Colors.red,));
                                                  }
                                              )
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
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        child: InkWell(
                          onTap: () {
                            Product product = new Product({
                              "id": 10,
                              "name": "Red Sauce Pasta",
                              "price": 209,
                              "category": "Pasta",
                              "description": "Tangy tomato pasta",
                              "rating": 4.5,
                              "img": "assets/images/Red_Sauce_Pasta.png",
                            });
                            Navigator.push(context, MaterialPageRoute(builder: (context) => ProductScreen(product),),);
                          },
                          child: Container(
                            width: 130,
                            height: 190,
                            child: Column(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    child: Image.asset("assets/images/Red_Sauce_Pasta.png",),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Container(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Red Sauce Pasta", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                                          Text("Tangy tomato pasta", style: TextStyle(color: Colors.grey.shade700,fontWeight: FontWeight.bold, fontSize: 12,),),
                                          Row(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text("Rs 239", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red,fontSize: 16,),),
                                              Builder(
                                                  builder:(context){
                                                    Product product=new Product({
                                                      "id": 10,
                                                      "name": "Red Sauce Pasta",
                                                      "price": 209,
                                                      "category": "Pasta",
                                                      "description": "Tangy tomato pasta",
                                                      "rating": 4.5,
                                                      "img": "assets/images/Red_Sauce_Pasta.png",
                                                    });
                                                    return Provider.of<FavouriteService>(context).isAdded(product)?
                                                    IconButton(onPressed: (){
                                                      Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                                    }, icon: Icon(Icons.favorite_outlined,color: Colors.red,)):
                                                    IconButton(onPressed: (){
                                                      Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                                    }, icon: Icon(Icons.favorite_outline,color: Colors.red,));
                                                  }
                                              )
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
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                Text("Newest", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
                SizedBox(height: 10),
                InkWell(
                  onTap: () {
                    Product product = new Product({
                      "id": 5,
                      "name": "Burger",
                      "price": 119,
                      "category": "Pasta",
                      "description": "Taste ou burger",
                      "rating": 4.2,
                      "img": "assets/images/burger.png",
                    });
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ProductScreen(product),),);
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: 160,
                    child: Card(
                      color: Colors.white,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Image.asset("assets/images/burger.png",height: 140,),
                          ),
                          Expanded(
                            flex: 4,
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Container(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:CrossAxisAlignment.start,
                                      children: [
                                        Text("Burger",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,),),
                                        Text("Taste our burger", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700, fontSize: 18,),),
                                        Row(
                                          children: [
                                            Icon(Icons.star,color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.grey, size: 23,),
                                          ],
                                        ),
                                        Text("Rs 119",style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19,),),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:CrossAxisAlignment.end,
                                      children: [
                                        Builder(
                                            builder:(context){
                                              Product product=new Product({
                                                "id": 5,
                                                "name": "Burger",
                                                "price": 119,
                                                "category": "Pasta",
                                                "description": "Taste ou burger",
                                                "rating": 4.2,
                                                "img": "assets/images/burger.png",
                                              });
                                              return Provider.of<FavouriteService>(context).isAdded(product)?
                                              IconButton(onPressed: (){
                                                Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                              }, icon: Icon(Icons.favorite_outlined,color: Colors.red,)):
                                              IconButton(onPressed: (){
                                                Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                              }, icon: Icon(Icons.favorite_outline,color: Colors.red,));
                                            }
                                        ),
                                        SizedBox(height: 45),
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
                  ),
                ),
                SizedBox(height: 8),
                InkWell(
                  onTap: () {
                    Product product = new Product({
                      "id": 56,
                      "name": "Gulab Jamun",
                      "price": 99,
                      "category": "Dessert",
                      "description": "Taste ou burger",
                      "rating": 4.5,
                      "img": "assets/images/Gulab_Jamun.png",
                    });
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ProductScreen(product),),);
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: 160,
                    child: Card(
                      color: Colors.white,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Image.asset("assets/images/Gulab_Jamun.png",height: 140,),
                          ),
                          Expanded(
                            flex: 4,
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Container(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:CrossAxisAlignment.start,
                                      children: [
                                        Text("Gulab Jamun", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,),),
                                        Text("Indian sweet", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700, fontSize: 18,),),
                                        Row(
                                          children: [
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.grey, size: 23,),
                                          ],
                                        ),
                                        Text("Rs 99", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19,),),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Builder(
                                            builder:(context){
                                              Product product=new Product({
                                                "id": 56,
                                                "name": "Gulab Jamun",
                                                "price": 99,
                                                "category": "Dessert",
                                                "description": "Taste ou burger",
                                                "rating": 4.5,
                                                "img": "assets/images/Gulab_Jamun.png",
                                              });
                                              return Provider.of<FavouriteService>(context).isAdded(product)?
                                              IconButton(onPressed: (){
                                                Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                              }, icon: Icon(Icons.favorite_outlined,color: Colors.red,)):
                                              IconButton(onPressed: (){
                                                Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                              }, icon: Icon(Icons.favorite_outline,color: Colors.red,));
                                            }
                                        ),
                                        SizedBox(height: 45),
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
                  ),
                ),
                SizedBox(height: 8),
                InkWell(
                  onTap: () {
                    Product product = new Product({
                      "id": 19,
                      "name": "Chole Masala",
                      "price": 199,
                      "category": "Indian",
                      "description": "Punjabi chola",
                      "rating": 4.4,
                      "img": "assets/images/Chole_Masala.png",
                    });
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ProductScreen(product),),);
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: 160,
                    child: Card(
                      color: Colors.white,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Image.asset("assets/images/Chole_Masala.png", height: 140,),
                          ),
                          Expanded(
                            flex: 4,
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Container(
                                child: Row(
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:CrossAxisAlignment.start,
                                      children: [
                                        Text("Chole Masala", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,),),
                                        Text("Punjabi chole", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700, fontSize: 18,),),
                                        Row(
                                          children: [Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.grey, size: 23,),
                                          ],
                                        ),
                                        Text("Rs 199", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19,),),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:CrossAxisAlignment.end,
                                      children: [
                                        Builder(
                                            builder:(context){
                                              Product product=new Product({
                                                "id": 19,
                                                "name": "Chole Masala",
                                                "price": 199,
                                                "category": "Indian",
                                                "description": "Punjabi chola",
                                                "rating": 4.4,
                                                "img": "assets/images/Chole_Masala.png",
                                              });
                                              return Provider.of<FavouriteService>(context).isAdded(product)?
                                              IconButton(onPressed: (){
                                                Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                              }, icon: Icon(Icons.favorite_outlined,color: Colors.red,)):
                                              IconButton(onPressed: (){
                                                Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                              }, icon: Icon(Icons.favorite_outline,color: Colors.red,));
                                            }
                                        ),
                                        SizedBox(height: 45),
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
                  ),
                ),
                SizedBox(height: 8),
                InkWell(
                  onTap: () {
                    Product product = new Product({
                      "id": 9,
                      "name": "White Sauce Pasta",
                      "price": 209,
                      "category": "Dessert",
                      "description": "Creamy veg pasta",
                      "rating": 4.4,
                      "img": "assets/images/White_Sauce_Pasta.png",
                    });
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ProductScreen(product),),);
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: 160,
                    child: Card(
                      color: Colors.white,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Image.asset("assets/images/White_Sauce_Pasta.png", height: 140,),
                          ),
                          Expanded(
                            flex: 4,
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Container(
                                child: Row(
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:CrossAxisAlignment.start,
                                      children: [
                                        Text("White Sauce Pasta", style: TextStyle(fontSize: 21,fontWeight: FontWeight.bold,),),
                                        Text("Creamy veg pasta",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.grey.shade700,fontSize: 18,),),
                                        Row(
                                          children: [
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                            Icon(Icons.star, color: Colors.grey, size: 23,),
                                          ],
                                        ),
                                        Text("Rs 209", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19,),),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:CrossAxisAlignment.end,
                                      children: [
                                        Builder(
                                            builder:(context){
                                              Product product=new Product({
                                                "id": 9,
                                                "name": "White Sauce Pasta",
                                                "price": 209,
                                                "category": "Dessert",
                                                "description": "Creamy veg pasta",
                                                "rating": 4.4,
                                                "img": "assets/images/White_Sauce_Pasta.png",
                                              });
                                              return Provider.of<FavouriteService>(context).isAdded(product)?
                                              IconButton(onPressed: (){
                                                Provider.of<FavouriteService>(context,listen: false).removeFromFavourites(product);
                                              }, icon: Icon(Icons.favorite_outlined,color: Colors.red,)):
                                              IconButton(onPressed: (){
                                                Provider.of<FavouriteService>(context,listen: false).addToFavourite(product);
                                              }, icon: Icon(Icons.favorite_outline,color: Colors.red,));
                                            }
                                        ),
                                        SizedBox(height: 45),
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
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
