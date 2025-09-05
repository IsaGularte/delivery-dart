// lib/models/food.dart

class Food {
  // CORREÇÃO: Mudamos de 'int' para 'String'
  final String id;
  final String name;
  final String image;
  final String description;
  final double price;
  // CORREÇÃO: O ID do restaurante também é uma String
  final String restaurantId;

  Food({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
    required this.restaurantId,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      restaurantId: json['restaurantId'],
    );
  }
}