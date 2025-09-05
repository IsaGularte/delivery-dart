// lib/models/restaurant.dart

class Restaurant {
  // CORREÇÃO: Mudamos de 'int' para 'String'
  final String id;
  final String name;
  final String image;
  final String description;
  // A API de /restaurants não envia a lista de comidas, então vamos remover
  // final List<Food> foods;

  Restaurant({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    // required this.foods,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    // A API de /restaurants não envia a lista de comidas, então removemos a lógica
    // List<Food> foodsList = [];
    // if (json['foods'] != null && json['foods'] is List) {
    //   var foodData = json['foods'] as List;
    //   foodsList = foodData.map((foodJson) => Food.fromJson(foodJson)).toList();
    // }

    return Restaurant(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      description: json['description'],
      // foods: foodsList,
    );
  }
}