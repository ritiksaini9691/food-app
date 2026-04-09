import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Entity/product.dart';
import 'package:restaurant/Screens/CategoriesPage.dart';
import 'package:restaurant/Screens/ProductScreen.dart';
import 'package:restaurant/Services/FavouriteService.dart';

class Favourites extends StatefulWidget {

  @override
  State<Favourites> createState() => _FavouritesState();
}

class _FavouritesState extends State<Favourites> {
  List<Product> favourite = [];

  void loadFavourite() {
    favourite = Provider.of<FavouriteService>(context, listen: false,).allFavourites();
    setState(() {

    });
  }
  @override
  void initState() {
    loadFavourite();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            favourite.isEmpty
                ? SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: Center(
                      child: Column(
                        children: [
                          Container(
                            width: 300,
                            height: 300,
                            child: Image.asset("assets/images/Favourite_image.png",),
                          ),
                          Text("No Favorite Items", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,),),
                          SizedBox(height: 30,),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.all(Radius.circular(12),
                              ),
                            ),
                            child: Container(
                              height: 35,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12)
                              ),
                              child: TextButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => CategoriesPage(),),);
                                },
                                child: Text("Add To Favorites", style: TextStyle(fontWeight: FontWeight.bold),),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : Column(
                    children: [
                      ...favourite.map((item) => Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              height: 170,
                              child: InkWell(
                                onTap: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductScreen(item)));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Card(
                                    color: Colors.white,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 4,
                                          child: Image.asset(item.getImg(),height: 140,),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Padding(
                                            padding: const EdgeInsets.all(4),
                                            child: Container(
                                              child: Row(
                                                crossAxisAlignment:CrossAxisAlignment.start,
                                                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisAlignment:MainAxisAlignment.spaceAround,
                                                      crossAxisAlignment:CrossAxisAlignment.start,
                                                      children: [
                                                        Text(item.getName(), style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                                                        Text(item.getDescription(), style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700, fontSize: 18,),maxLines: 2,overflow: TextOverflow.ellipsis,),
                                                        Row(
                                                          children: [
                                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                                            Icon(Icons.star, color: Colors.red, size: 23,),
                                                            Icon(Icons.star, color: Colors.grey, size: 23,),
                                                          ],
                                                        ),
                                                        Text("Rs ${item.getPrice().toString()}", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19,),),
                                                      ],
                                                    ),
                                                  ),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    children: [
                                                      IconButton(
                                                        onPressed: () {
                                                          Provider.of<FavouriteService>(context, listen: false,).removeFromFavourites(item,);
                                                          loadFavourite();
                                                        },
                                                        icon: Icon(Icons.favorite, color: Colors.red,),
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
                                ),
                              ),),
                      ).toList(),
                    ],
            ),
          ],
        ),
      ),
    );
  }
}
