class Product
{
   int id=0;
   String name="";
   String description="";
   String category="";
   String img="";
   int price=0;
   double rating=0;
   int qty=0;

  Product(Map<String, dynamic> map)
  {
    this.id=map['id'];
    this.name=map['name'];
    this.price=map['price'];
    this.img=map['img'];
    this.description=map['description'];
    this.category=map['category'];
    this.rating=map['rating'];
    this.qty=0;
  }

   void setId(int id)
   {
     this.id=id;
   }
   void setName(String name)
   {
     this.name=name;
   }
   void setImg(String img)
   {
     this.img=img;
   }
   void setPrice(int price)
   {
     this.price=price;
   }
   void setRating(double rating)
   {
     this.rating=rating;
   }
   void setCategory(String category)
   {
     this.category=category;
   }
   void setDescription(String description)
   {
     this.description=description;
   }

   int getId()
   {
     return id;
   }
   String getName()
   {
     return name;
   }
   String getImg()
   {
     return img;
   }
   int getPrice()
   {
     return price;
   }
   String getDescription()
   {
     return description;
   }
   double getRating()
   {
     return rating;
   }
   String getCategory()
   {
     return category;
   }

   @override
  String toString() {
    return 'Product{id: $id, name: $name, description: $description, category: $category, img: $img, price: $price, rating: $rating, qty: $qty}';
  }

  Map<String,dynamic> toMap()
  {
    return {
      'id':this.id,
    'name':this.name,
    'price':this.price,
    'img':this.img,
    'description':this.description,
    'category':this.category,
    'rating':this.rating,
    'qty':this.qty,
    };
  }
}