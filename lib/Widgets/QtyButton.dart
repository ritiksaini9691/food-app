import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Entity/product.dart';
import 'package:restaurant/Services/CartService.dart';

class QtyButton extends StatefulWidget {
  Product? product;

  QtyButton(Product product) {
    this.product = product;
  }

  @override
  State<QtyButton> createState() => _QtyButtonState();
}

class _QtyButtonState extends State<QtyButton> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    index = Provider.of<CartService>(context, listen: false,).getIndexByProduct(widget.product!);
    return Container(
      width: 120,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              Provider.of<CartService>(context, listen: false).decement(index);
            },
            icon: Icon(Icons.remove, size: 25, color: Colors.white),
          ),
          Text(Provider.of<CartService>(context,).getProductByIndex(index).qty.toString(), style: TextStyle(fontSize: 20, color: Colors.white),),
          IconButton(
            onPressed: () {
              Provider.of<CartService>(context, listen: false).increment(index);
            },
            icon: Icon(Icons.add, color: Colors.white, size: 25),
          ),
        ],
      ),
    );
  }
}
