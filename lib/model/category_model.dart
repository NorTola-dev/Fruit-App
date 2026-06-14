class CategoryModel {
  String name;
  String image;
  CategoryModel({required this.image, required this.name});
}

List<CategoryModel> cateroryList = [
  CategoryModel(image: 'https://cdn-icons-png.flaticon.com/128/2153/2153786.png', name: "vegetable"),
  CategoryModel(image: 'https://cdn-icons-png.flaticon.com/128/1625/1625048.png', name: 'Fruit'),
  CategoryModel(image: 'https://cdn-icons-png.flaticon.com/128/869/869664.png', name: 'Milk'),
  CategoryModel(image: 'https://cdn-icons-png.flaticon.com/128/2713/2713474.png', name: 'Egg'),
  CategoryModel(image: 'https://cdn-icons-png.flaticon.com/128/2738/2738730.png', name: 'Drink'),
  CategoryModel(image: 'https://cdn-icons-png.flaticon.com/128/2553/2553691.png', name: "Snack")
];