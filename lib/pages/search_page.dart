import 'package:flutter/material.dart';
import 'package:pizzaria/api/api_service.dart';
import 'package:pizzaria/models/restaurant.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final ApiService apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  List<Restaurant> _allRestaurants = [];
  List<Restaurant> _filteredRestaurants = [];
  
  // Variáveis para controlar o estado da tela
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    // Adiciona um "ouvinte" para o campo de busca
    _searchController.addListener(_filterRestaurants);
    // Busca os dados da API
    _fetchRestaurants();
  }

  // Função para buscar os dados da API
  Future<void> _fetchRestaurants() async {
    try {
      final restaurants = await apiService.getRestaurants();
      setState(() {
        _allRestaurants = restaurants;
        _filteredRestaurants = []; // Começa com a lista vazia até o usuário digitar
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = "Erro ao carregar: $e";
        _isLoading = false;
      });
    }
  }

  // Função que realiza o filtro da busca
  void _filterRestaurants() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredRestaurants = []; // Se a busca estiver vazia, não mostra nada
      } else {
        _filteredRestaurants = _allRestaurants.where((restaurant) {
          final restaurantName = restaurant.name.toLowerCase();
          return restaurantName.contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterRestaurants);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // O campo de busca fica na AppBar
        title: TextField(
          controller: _searchController,
          autofocus: true, // Foca no campo de texto automaticamente
          decoration: const InputDecoration(
            hintText: "Buscar restaurante...",
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white70),
          ),
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        // Adiciona um botão de limpar no campo de busca
        actions: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () => _searchController.clear(),
            )
        ],
      ),
      body: _buildBody(),
    );
  }

  // Widget que constrói o corpo da tela com base no estado atual
  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!));
    }

    // Se a busca está vazia, mostra uma mensagem inicial
    if (_searchController.text.isEmpty) {
      return const Center(
        child: Text("Digite o nome de um restaurante para começar."),
      );
    }

    // Se a busca não retornou resultados
    if (_filteredRestaurants.isEmpty) {
      return const Center(child: Text("Nenhum restaurante encontrado."));
    }

    // Mostra a lista de resultados
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: _filteredRestaurants.length,
      itemBuilder: (context, index) {
        final restaurant = _filteredRestaurants[index];
        // Reutilizamos o mesmo Card da tela principal
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                '/restaurant_detail',
                arguments: restaurant.id,
              );
            },
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  restaurant.image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported, size: 50),
                ),
              ),
              title: Text(restaurant.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(restaurant.description, maxLines: 2, overflow: TextOverflow.ellipsis),
            ),
          ),
        );
      },
    );
  }
}