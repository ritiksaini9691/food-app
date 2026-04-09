import 'package:flutter/cupertino.dart';
import 'package:restaurant/Data/ProductsData.dart';
import 'package:restaurant/Entity/product.dart';

class ProductService extends ChangeNotifier
{
  List<Product>data=products;
  List<Product> getAllProduct()
  {
    return data;
  }

  List<Product> getAllProductByCategory(String category)
  {
    List<Product> temp=[];
    data.forEach((item)=>{
      if(item.getCategory().toString().toUpperCase()==category.toUpperCase())
        {
          temp.add(item)
        }
    });
    return temp;
  }

  List<String> getAllCategories()
  {
    //     [a,a,a,b,b,c,c,d]        [a,b,c,d]
    Set<String> temp = new Set();
    data.forEach((item)=>{
      temp.add(item.getCategory())
    });
    return temp.toList();
  }
}