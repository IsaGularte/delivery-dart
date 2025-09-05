// lib/api/api_service.dart

// ===================================================================
// 1. IMPORTS: Estas linhas são essenciais. Elas dizem ao arquivo
// onde encontrar as definições de 'http', 'jsonDecode', 'Restaurant', etc.
// ===================================================================
import 'dart:convert';
import 'dart:developer' as developer; // Para depuração
import 'package:http/http.dart' as http;
import 'package:pizzaria/models/restaurant.dart';
import 'package:pizzaria/models/user.dart';
import 'package:pizzaria/models/food.dart';

// ===================================================================
// 2. DEFINIÇÃO DA CLASSE: Todo o código deve estar dentro desta classe.
// ===================================================================
class ApiService {
  // A variável _baseUrl precisa estar aqui, como um membro da classe.
  final String _baseUrl = "https://apifakedelivery.vercel.app";

  /// Busca a lista de todos os restaurantes.
  Future<List<Restaurant>> getRestaurants() async {
    final response = await http.get(Uri.parse('$_baseUrl/restaurants'));

    // Linha de depuração para vermos a resposta da API no console
    developer.log(response.body, name: 'API Response (Restaurants)');

    if (response.statusCode == 200) {
      final dynamic decodedBody = jsonDecode(utf8.decode(response.bodyBytes));

      if (decodedBody is List) {
        List<Restaurant> restaurants = decodedBody
            .map((dynamic item) => Restaurant.fromJson(item))
            .toList();
        return restaurants;
      } else {
        return []; // Retorna lista vazia se a resposta não for uma lista
      }
    } else {
      throw Exception('Falha ao carregar a lista de restaurantes');
    }
  }

  /// Busca os detalhes de um restaurante específico pelo seu ID.
  Future<Restaurant> getRestaurantDetails(String id) async {
    final response = await http.get(Uri.parse('$_baseUrl/restaurants/$id'));
    if (response.statusCode == 200) {
      return Restaurant.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
    } else {
      throw Exception('Falha ao carregar os detalhes do restaurante');
    }
  }

  /// Busca os detalhes de um item de comida específico pelo seu ID.
  Future<Food> getFoodDetails(String id) async {
    final response = await http.get(Uri.parse('$_baseUrl/foods/$id'));
    if (response.statusCode == 200) {
      return Food.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
    } else {
      throw Exception('Falha ao carregar os detalhes da comida');
    }
  }

  /// Busca o perfil de um usuário específico pelo seu ID.
  Future<User> getUserProfile(String id) async {
    final response = await http.get(Uri.parse('$_baseUrl/users/$id'));
    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
    } else {
      throw Exception('Falha ao carregar o perfil do usuário');
    }
  }

  Future<List<Food>> getFoodsForRestaurant(String restaurantId) async {
    final response = await http.get(Uri.parse('$_baseUrl/foods'));

    if (response.statusCode == 200) {
      List<dynamic> allFoodsJson = jsonDecode(utf8.decode(response.bodyBytes));
      List<Food> allFoods = allFoodsJson.map((json) => Food.fromJson(json)).toList();
      
      // Filtra a lista para retornar apenas as comidas do restaurante desejado
      List<Food> restaurantFoods = allFoods.where((food) => food.restaurantId == restaurantId).toList();
      
      return restaurantFoods;
    } else {
      throw Exception('Falha ao carregar as comidas');
    }
  }

  /// Autentica um usuário com base no email e senha.
  /// Retorna um objeto [User] em caso de sucesso, ou [null] se as credenciais forem inválidas.
  Future<User?> login(String email, String password) async {
    final response = await http.get(Uri.parse('$_baseUrl/users'));

    if (response.statusCode == 200) {
      List<dynamic> usersJson = jsonDecode(utf8.decode(response.bodyBytes));
      
      // Procura na lista por um usuário que corresponda ao email e senha
      for (var userJson in usersJson) {
        if (userJson['email'] == email && userJson['senha'] == password) {
          // Encontrou! Retorna o objeto User.
          return User.fromJson(userJson);
        }
      }
      
      // Se o loop terminar e não encontrar ninguém, as credenciais estão erradas.
      return null;
    } else {
      // Se a chamada à API falhar, lança uma exceção.
      throw Exception('Falha ao conectar com o servidor de autenticação.');
    }
  }
}