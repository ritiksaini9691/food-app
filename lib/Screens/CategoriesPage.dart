import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Screens/CategoriesProduct.dart';
import 'package:restaurant/Services/ProductService.dart';

class CategoriesPage extends StatefulWidget {
  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  List<String> categories = [];

  void loadCategories() {
    categories = Provider.of<ProductService>(
      context,
      listen: false,
    ).getAllCategories();
    setState(() {});
  }

  @override
  void initState() {
    loadCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Dishes Categories", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),),
        ),
        body: GridView.builder(
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
          ),
          itemBuilder: (context, index) => Card(
            child: InkWell(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context) => Categories(categories[index]),),);
                },
              child: Center(
                child: Text("${categories[index]}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),),
              ),
            ), margin: EdgeInsets.all(5),
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
