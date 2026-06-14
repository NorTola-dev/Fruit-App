class ProductModel {
  String name;
  String image;
  double price;
  String type;
  double rating;
  String details;
  int dis;
  bool is_fav;
  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.type,
    required this.details,
    required this.rating,
    required this.dis,
    required this.is_fav,
  });
}

List<ProductModel> productList = [
  ProductModel(
    name: "Apple",
    image: "https://images.unsplash.com/photo-1567306226416-28f0efdc88ce",
    price: 1.5,
    type: "Fruit",
    details: "Fresh red apple",
    rating: 4.8,
    dis: 0,
    is_fav: false,
  ),

  ProductModel(
    name: "Orange",
    image:
        "https://i.pinimg.com/736x/0e/02/fa/0e02fac136406d4df30e35608fb76ed9.jpg",
    price: 2.0,
    type: "Fruit",
    details: "Sweet orange",
    rating: 4.7,
    dis: 0,
    is_fav: false,
  ),

  ProductModel(
    name: "Carrot",
    image: "https://images.unsplash.com/photo-1447175008436-054170c2e979",
    price: 1.2,
    type: "Vegetable",
    details: "Organic carrot",
    rating: 4.5,
    dis: 15,
    is_fav: false,
  ),

  ProductModel(
    name: "Broccoli",
    image: "https://images.unsplash.com/photo-1459411621453-7b03977f4bfc",
    price: 2.5,
    type: "Vegetable",
    details: "Fresh broccoli",
    rating: 4.6,
    dis: 0,
    is_fav: false,
  ),

  ProductModel(
    name: "Fresh Milk",
    image: "https://images.unsplash.com/photo-1550583724-b2692b85b150",
    price: 3.0,
    type: "Milk",
    details: "Pure cow milk",
    rating: 4.9,
    dis: 20,
    is_fav: false,
  ),

  ProductModel(
    name: "Chocolate Milk",
    image: "https://images.unsplash.com/photo-1519864600265-abb23847ef2c",
    price: 3.5,    type: "Milk",
    details: "Chocolate flavored milk",
    rating: 4.8,
    dis: 15,
    is_fav: false,
  ),

  ProductModel(
    name: "Chicken Egg",
    image: "https://images.unsplash.com/photo-1506976785307-8732e854ad03",
    price: 2.5,
    type: "Egg",
    details: "Farm fresh eggs",
    rating: 4.7,
    dis: 5,
    is_fav: false,
  ),

  ProductModel(
    name: "Duck Egg",
    image: "https://images.unsplash.com/photo-1582722872445-44dc5f7e3c8f",
    price: 3.0,
    type: "Egg",
    details: "Fresh duck eggs",
    rating: 4.6,
    dis: 0,
    is_fav: false,
  ),

  ProductModel(
    name: "Coca Cola",
    image: "https://images.unsplash.com/photo-1629203851122-3726ecdf080e",
    price: 1.0,
    type: "Drink",
    details: "Soft drink",
    rating: 4.8,
    dis: 20,
    is_fav: false,
  ),

  ProductModel(
    name: "Orange Juice",
    image: "https://images.unsplash.com/photo-1600271886742-f049cd451bba",
    price: 2.0,
    type: "Drink",
    details: "Natural juice",
    rating: 4.7,
    dis: 15,
    is_fav: false,
  ),

  ProductModel(
    name: "Potato Chips",
    image: "https://images.unsplash.com/photo-1566478989037-eec170784d0b",
    price: 1.5,
    type: "Snack",
    details: "Crunchy chips",
    rating: 4.5,
    dis: 25,
    is_fav: false,
  ),

  ProductModel(
    name: "Cookies",
    image: "https://images.unsplash.com/photo-1499636136210-6f4ee915583e",
    price: 2.5,
    type: "Snack",
    details: "Chocolate cookies",
    rating: 4.8,
    dis: 10,
    is_fav: false,
  ),

  ProductModel(
    name: "Banana",
    image: "https://images.unsplash.com/photo-1603833665858-e61d17a86224",
    price: 1.8,
    type: "Fruit",
    details: "Fresh banana",
    rating: 4.9,
    dis: 12,
    is_fav: false,
  ),
];
