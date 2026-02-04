import 'dart:convert';
import 'package:foods_app/Module/Product_Api.dart';

class ApiService {
  static Future<List<Products>> getProducts() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Your original JSON data
    const String jsonData = '''
{
  "products": [
    {
      "id": 1,
      "name": "Chocolate Cake",
      "category": "Cake",
      "price": 6.5,
      "image": "https://png.pngtree.com/png-clipart/20240327/original/pngtree-delicious-chocolate-cake-png-image_14699096.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.7,
        "count": 58
      }
    },
    {
      "id": 2,
      "name": "Vanilla Cake",
      "category": "Cake",
      "price": 6,
      "image": "https://png.pngtree.com/png-vector/20240917/ourmid/pngtree-vanilla-cake-png-image_13846821.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.5,
        "count": 47
      }
    },
    {
      "id": 3,
      "name": "Strawberry Cake",
      "category": "Cake",
      "price": 7,
      "image": "https://png.pngtree.com/png-clipart/20241114/original/pngtree-frosted-strawberry-cake-png-image_17031855.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.8,
        "count": 62
      }
    },
    {
      "id": 4,
      "name": "Red Velvet Cake",
      "category": "Cake",
      "price": 7.5,
      "image": "https://png.pngtree.com/png-clipart/20241129/original/pngtree-red-velvet-cake-png-image_17407903.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.9,
        "count": 74
      }
    },
    {
      "id": 5,
      "name": "Cheesecake",
      "category": "Cake",
      "price": 8,
      "image": "https://png.pngtree.com/png-vector/20240130/ourmid/pngtree-cheesecake-png-with-ai-generated-png-image_11571900.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.8,
        "count": 81
      }
    },
    {
      "id": 6,
      "name": "Grilled Chicken",
      "category": "Chicken",
      "price": 9,
      "image": "https://static.vecteezy.com/system/resources/thumbnails/021/665/568/small/delicious-grilled-chicken-cutout-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.4,
        "count": 105
      }
    },
    {
      "id": 7,
      "name": "Fried Chicken Wings",
      "category": "Chicken",
      "price": 8.5,
      "image": "https://static.vecteezy.com/system/resources/thumbnails/046/828/257/small/deep-fried-chicken-wings-isolated-on-transparent-background-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.6,
        "count": 112
      }
    },
    {
      "id": 8,
      "name": "Chicken Nugget",
      "category": "Chicken",
      "price": 7.5,
      "image": "https://static.vecteezy.com/system/resources/thumbnails/036/498/581/small_2x/ai-generated-chicken-nuggets-with-a-transparent-background-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.5,
        "count": 98
      }
    },
    {
      "id": 9,
      "name": "BBQ Chicken",
      "category": "Chicken",
      "price": 10,
      "image": "https://static.vecteezy.com/system/resources/previews/043/601/954/non_2x/grilled-chicken-on-isolated-transparent-background-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.3,
        "count": 89
      }
    },
    {
      "id": 10,
      "name": "Chicken Strips",
      "category": "Chicken",
      "price": 8,
      "image": "https://static.vecteezy.com/system/resources/thumbnails/049/390/845/small/crispy-chicken-tenders-served-with-honey-mustard-sauce-on-a-white-plate-transparent-background-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.2,
        "count": 76
      }
    },
    {
      "id": 11,
      "name": "Classic Fries",
      "category": "Fries",
      "price": 3.5,
      "image": "https://png.pngtree.com/png-vector/20250424/ourmid/pngtree-hot-and-crispy-french-fries-in-red-box-png-image_16097148.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.1,
        "count": 140
      }
    },
    {
      "id": 12,
      "name": "Curly Fries",
      "category": "Fries",
      "price": 4,
      "image": "https://png.pngtree.com/png-vector/20231121/ourmid/pngtree-golden-curly-fries-showcased-on-a-plate-png-image_10680744.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.2,
        "count": 123
      }
    },
    {
      "id": 13,
      "name": "Cheese Fries",
      "category": "Fries",
      "price": 4.5,
      "image": "https://static.vecteezy.com/system/resources/previews/055/085/163/non_2x/crispy-cheese-fries-on-transparent-background-free-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.6,
        "count": 98
      }
    },
    {
      "id": 14,
      "name": "Sweet Potato Fries",
      "category": "Fries",
      "price": 4.2,
      "image": "https://png.pngtree.com/png-vector/20231115/ourmid/pngtree-crispy-sweet-potato-fries-png-image_10600846.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.3,
        "count": 74
      }
    },
    {
      "id": 15,
      "name": "Seasoned Fries",
      "category": "Fries",
      "price": 3.8,
      "image": "https://file.aiquickdraw.com/imgcompressed/img/compressed_f91b678e86342da03a045b5bb82f5d1b.webp",
      "isFastFood": true,
      "rating": {
        "rate": 4.2,
        "count": 88
      }
    },
    {
      "id": 16,
      "name": "Pepperoni Pizza",
      "category": "Pizza",
      "price": 11,
      "image": "https://png.pngtree.com/png-clipart/20230928/original/pngtree-pepperoni-pizza-isolated-with-clipping-path-png-image_13007847.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.8,
        "count": 152
      }
    },
    {
      "id": 17,
      "name": "Margherita Pizza",
      "category": "Pizza",
      "price": 10.5,
      "image": "https://png.pngtree.com/png-clipart/20250221/original/pngtree-margherita-pizza-white-background-png-image_20491217.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.7,
        "count": 137
      }
    },
    {
      "id": 18,
      "name": "BBQ Chicken Pizza",
      "category": "Pizza",
      "price": 12,
      "image": "https://static.vecteezy.com/system/resources/previews/046/861/124/non_2x/a-delicious-bbq-chicken-pizza-isolated-on-a-transparent-background-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.5,
        "count": 121
      }
    },
    {
      "id": 19,
      "name": "Veggie Pizza",
      "category": "Pizza",
      "price": 10,
      "image": "https://png.pngtree.com/png-vector/20241124/ourmid/pngtree-savory-veggie-pizza-with-olives-and-tomatoes-perfect-for-culinary-themed-png-image_14555691.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.4,
        "count": 110
      }
    },
    {
      "id": 20,
      "name": "Hawaiian Pizza",
      "category": "Pizza",
      "price": 12.5,
      "image": "https://png.pngtree.com/png-vector/20240724/ourmid/pngtree-hawaiian-pizza-with-pineapple-png-image_13047011.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.2,
        "count": 98
      }
    },
    {
      "id": 21,
      "name": "Classic Burger",
      "category": "Burger",
      "price": 7,
      "image": "https://png.pngtree.com/png-clipart/20250301/original/pngtree-classic-hamburger-with-fresh-ingredients-isolated-on-transparent-background-for-fast-png-image_20539441.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.4,
        "count": 168
      }
    },
    {
      "id": 22,
      "name": "Cheese Burger",
      "category": "Burger",
      "price": 7.5,
      "image": "https://png.pngtree.com/png-clipart/20231020/original/pngtree-3d-illustration-cheese-burger-png-image_13381662.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.6,
        "count": 149
      }
    },
    {
      "id": 23,
      "name": "Bacon Burger",
      "category": "Burger",
      "price": 8,
      "image": "https://png.pngtree.com/png-vector/20250215/ourmid/pngtree-bacon-burger-isolated-on-white-background-png-image_15482737.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.5,
        "count": 132
      }
    },
    {
      "id": 24,
      "name": "Double Burger",
      "category": "Burger",
      "price": 8.5,
      "image": "https://png.pngtree.com/png-clipart/20240310/original/pngtree-tasty-double-patty-burger-isolated-png-image_14552993.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.7,
        "count": 120
      }
    },
    {
      "id": 25,
      "name": "Veggie Burger",
      "category": "Burger",
      "price": 7.2,
      "image": "https://png.pngtree.com/png-clipart/20250218/original/pngtree-delicious-veggie-burger-with-fresh-ingredients-isolated-on-transparent-background-for-png-image_20469173.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.3,
        "count": 98
      }
    },
    {
      "id": 26,
      "name": "Cola Drink",
      "category": "Drink",
      "price": 2.5,
      "image": "https://png.pngtree.com/png-vector/20260116/ourmid/pngtree-realistic-coca-cola-ziburta-image-on-white-background-png-image_18546294.webp",
      "isFastFood": true,
      "rating": {
        "rate": 4,
        "count": 200
      }
    },
    {
      "id": 27,
      "name": "Orange Soda",
      "category": "Drink",
      "price": 2.6,
      "image": "https://png.pngtree.com/png-vector/20250429/ourmid/pngtree-iconic-orange-fanta-can-with-condensation-png-image_16058435.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.1,
        "count": 180
      }
    },
    {
      "id": 28,
      "name": "Lemonade",
      "category": "Drink",
      "price": 3,
      "image": "https://static.vecteezy.com/system/resources/previews/059/633/035/non_2x/refreshing-lemonade-drink-with-slices-and-straw-on-transparent-background-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.2,
        "count": 145
      }
    },
    {
      "id": 29,
      "name": "Iced Tea",
      "category": "Drink",
      "price": 3.2,
      "image": "https://png.pngtree.com/png-clipart/20241114/original/pngtree-a-glass-of-iced-tea-with-green-leaf-on-transparent-background-png-image_17030416.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.3,
        "count": 152
      }
    },
    {
      "id": 30,
      "name": "Milkshake",
      "category": "Drink",
      "price": 3.5,
      "image": "https://static.vecteezy.com/system/resources/previews/054/647/730/non_2x/strawberry-milkshake-with-whipped-cream-isolated-on-a-transparent-background-free-png.png",
      "isFastFood": true,
      "rating": {
        "rate": 4.5,
        "count": 170
      }
    }
  ]
}
    ''';
    
    try {
      final data = jsonDecode(jsonData);
      final List list = data['products'];
      return list.map((e) => Products.fromJson(e)).toList();
    } catch (e) {
      print('❌ Error loading products: $e');
      rethrow;
    }
  }
}