// lib/main.dart

import 'package:flutter/material.dart';
import 'package:pizzaria/pages/cadastro_page.dart'; 
import 'package:pizzaria/pages/food_detail_page.dart';
import 'package:pizzaria/pages/login_page.dart'; 
import 'package:pizzaria/pages/profile_page.dart';
import 'package:pizzaria/pages/restaurant_detail_page.dart';
import 'package:pizzaria/pages/restaurants_page.dart';
import 'package:pizzaria/pages/search_page.dart'; 
import 'package:pizzaria/utils/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Romano\'s Pizzaria',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      
      initialRoute: '/login',
      
      routes: {
        // Rota da tela principal (após o login)
        '/': (context) => const RestaurantsPage(),
        // Novas rotas de autenticação
        '/login': (context) => const LoginPage(),
        '/cadastro': (context) => const CadastroPage(),
        '/search': (context) => const SearchPage(),

        // Rotas existentes
        '/restaurant_detail': (context) => const RestaurantDetailPage(),
        '/food_detail': (context) => const FoodDetailPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}