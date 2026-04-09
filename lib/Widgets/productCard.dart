import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Entity/product.dart';
import 'package:restaurant/Screens/ProductScreen.dart';
import 'package:restaurant/Services/ProductService.dart';
import 'package:restaurant/Widgets/QtyButton.dart';

class ProductCard extends StatefulWidget {
  Product? product;

  ProductCard(Product product) {
    this.product = product;
  }

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  int index=0;
  List<String> categories = [];

  void loadCategories() {
    categories = Provider.of<ProductService>(context, listen: false,).getAllCategories();
    setState(() {
      
    });
  }
  @override
  void initState() {
    loadCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductScreen(widget.product!)));
        },
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          height: 140,
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: Container(
                  child: Image.asset("${widget.product!.getImg()}", height: 150),
                ),
              ),
              Expanded(
                flex: 6,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Container(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: .start,
                            children: [
                              Text("${widget.product!.getName()}", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),maxLines: 1,overflow: TextOverflow.ellipsis),
                              Text("${widget.product!.getDescription()}", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700, fontSize: 18,),maxLines: 2,overflow: TextOverflow.ellipsis,),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.red, size: 23),
                                  Icon(Icons.star, color: Colors.red, size: 23),
                                  Icon(Icons.star, color: Colors.red, size: 23),
                                  Icon(Icons.star, color: Colors.red, size: 23),
                                  Icon(Icons.star, color: Colors.grey, size: 23),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Rs ${widget.product!.getPrice()}", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19,),),
                                  QtyButton(widget.product!),
                                ],
                              ),
                            ],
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
    );
  }
}
