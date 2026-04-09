import 'package:flutter/cupertino.dart';
import 'package:restaurant/Entity/product.dart';

class FavouriteService extends ChangeNotifier
{
  List<Product>data=[];

  void addToFavourite(Product product)
  {
    data.add(product);
    notifyListeners();
  }

  List<Product> allFavourites()
  {
    return data;
  }

  void removeFromFavourites(Product product)
  {
    data.removeAt(getIndexByProduct(product));
    notifyListeners();
  }

  int getIndexByProduct(Product product)
  {
    int i=0;
    for(Product item in data)
    {
      if(item.name==product.name)
      {
        return i;
      }
      i++;
    }
    return -1;
  }

  bool isAdded(Product product)
  {
    for(Product item in data)
    {
      if(item.name==product.name)
      {
        return true;
      }
    }
    return false;
  }
}