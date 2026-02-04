class Products {
  int? id;
  String? name;
  String? category;
  double? price;
  String? image;
  bool? isFastFood;
  Rating? rating;

  Products({
    this.id,
    this.name,
    this.category,
    this.price,
    this.image,
    this.isFastFood,
    this.rating,
  });

  Products.fromJson(Map<String, dynamic> json) {
    try {
      id = json['id'];
      name = json['name'] ?? 'Unknown';
      category = json['category'] ?? 'General';
      
      // Handle price as both int and double
      if (json['price'] != null) {
        price = (json['price'] is int) 
            ? (json['price'] as int).toDouble() 
            : json['price'].toDouble();
      }
      
      image = json['image'] ?? '';
      isFastFood = json['isFastFood'] ?? false;
      rating = json['rating'] != null 
          ? Rating.fromJson(json['rating']) 
          : null;
    } catch (e) {
      print('Error parsing product: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'image': image,
      'isFastFood': isFastFood,
      'rating': rating?.toJson(),
    };
  }
}

class Rating {
  double? rate;
  int? count;

  Rating({this.rate, this.count});

  Rating.fromJson(Map<String, dynamic> json) {
    if (json['rate'] != null) {
      rate = (json['rate'] is int) 
          ? (json['rate'] as int).toDouble() 
          : json['rate'].toDouble();
    }
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    return {
      'rate': rate,
      'count': count,
    };
  }
}
