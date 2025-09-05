// lib/pages/restaurant_detail_page.dart

import 'package:flutter/material.dart';
import 'package:pizzaria/api/api_service.dart';
import 'package:pizzaria/models/food.dart';
import 'package:pizzaria/models/restaurant.dart';

class RestaurantDetailPage extends StatefulWidget {
  const RestaurantDetailPage({super.key});

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  late Future<Restaurant> futureRestaurant;
  // CORREÇÃO: Criamos um novo Future para buscar as comidas deste restaurante
  late Future<List<Food>> futureFoods;
  final ApiService apiService = ApiService();
  late String restaurantId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // CORREÇÃO: Recebemos o ID como String
    restaurantId = ModalRoute.of(context)!.settings.arguments as String;
    
    // Iniciamos as duas chamadas à API
    futureRestaurant = apiService.getRestaurantDetails(restaurantId);
    futureFoods = apiService.getFoodsForRestaurant(restaurantId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Usamos um FutureBuilder para aguardar os detalhes do restaurante
      body: FutureBuilder<Restaurant>(
        future: futureRestaurant,
        builder: (context, restaurantSnapshot) {
          if (restaurantSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (restaurantSnapshot.hasError) {
            return Center(child: Text("Erro: ${restaurantSnapshot.error}"));
          }

          final restaurant = restaurantSnapshot.data!;
          
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 250.0,
                floating: false,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(restaurant.name, style: const TextStyle(color: Colors.white, fontSize: 16.0)),
                  background: Image.network(
                    restaurant.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Cardápio",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        restaurant.description,
                        style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                      ),
                      const Divider(height: 32),
                    ],
                  ),
                ),
              ),
              // Usamos um segundo FutureBuilder aninhado para carregar as comidas
              FutureBuilder<List<Food>>(
                future: futureFoods,
                builder: (context, foodSnapshot) {
                  if (foodSnapshot.connectionState == ConnectionState.waiting) {
                    return const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()));
                  } else if (foodSnapshot.hasError) {
                    return SliverToBoxAdapter(child: Center(child: Text("Erro ao carregar cardápio: ${foodSnapshot.error}")));
                  } else if (!foodSnapshot.hasData || foodSnapshot.data!.isEmpty) {
                    return const SliverToBoxAdapter(child: Center(child: Text("Este restaurante não possui itens no cardápio.")));
                  }

                  final foods = foodSnapshot.data!;
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final food = foods[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(food.image),
                          ),
                          title: Text(food.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text(food.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                          trailing: Text(
                            'R\$ ${food.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/food_detail',
                              arguments: food.id, // food.id já é String
                            );
                          },
                        );
                      },
                      childCount: foods.length,
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}