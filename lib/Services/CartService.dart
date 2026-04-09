import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:restaurant/Entity/product.dart';
class CartService extends ChangeNotifier
{
  List<Product> cart=[];
  void addCart(Product product)
  {
    product.qty=1;
    cart.add(product);
    notifyListeners();
  }
  List<Product>getAllCart()
  {
    return cart;
  }
  void removeByIndex(int index)
  {
    cart.removeAt(index);
    notifyListeners();
  }
  void increment(int index)
  {
    cart[index].qty++;
    notifyListeners();
  }
  void decement(int index)
  {
    if(cart[index].qty==1)
    {
      cart.removeAt(index);
    }
    else
    {
      cart[index].qty--;
    }
    notifyListeners();
  }

  bool isAdded(Product product)
  {
    for(Product item in cart)
    {
     if(item.name==product.name)
       {
         return true;
       }
    }
    return false;
  }
  int getIndexByProduct(Product product)
  {
    int i=0;
    for(Product item in cart)
    {
      if(item.name==product.name)
      {
        return i;
      }
      i++;
    }
    return -1;
  }

  Product getProductByIndex(index)
  {
    return cart[index];
  }
  int getTotal()
  {
    int total=0;
    cart.forEach((item)=>{
      total=total+(item.getPrice()*item.qty)
    });
    return total;
  }

  void placeOrder()
  {
    FirebaseFirestore db=FirebaseFirestore.instance;
    db.collection("restraunt").add({
      "orders":cart.map((item)=>item.toMap()).toList()
    });
  }

  void clearCart()
  {
    cart.clear();
    notifyListeners();
  }
}