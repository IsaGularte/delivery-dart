// lib/pages/profile_page.dart

import 'package:flutter/material.dart';
import 'package:pizzaria/api/api_service.dart';
import 'package:pizzaria/models/user.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Future<User> futureUser;
  final ApiService apiService = ApiService();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final userId = ModalRoute.of(context)!.settings.arguments as String;
    futureUser = apiService.getUserProfile(userId);
  }

  void _logout() {
    // Navega para a tela de login e remove todas as outras telas da pilha.
    // Isso impede que o usuário pressione "voltar" para entrar novamente no app.
    Navigator.of(context).pushNamedAndRemoveUntil(
      '/login',
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Meu Perfil")),
      body: FutureBuilder<User>(
        future: futureUser,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Erro: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("Usuário não encontrado."));
          }

          final user = snapshot.data!;
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey.shade300,
                    child: Icon(
                      Icons.person,
                      size: 80,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    user.name,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    user.email,
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      // Lógica para editar perfil (futura implementação)
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Funcionalidade ainda não implementada.')),
                      );
                    },
                    child: const Text("Editar Perfil"),
                  ),
                  const SizedBox(height: 16),

                  // ==================================================
                  // NOVO BOTÃO DE LOGOUT
                  // ==================================================
                  ElevatedButton.icon(
                    icon: const Icon(Icons.logout),
                    label: const Text("Sair (Logout)"),
                    onPressed: _logout, // Chama a função de logout
                    style: ElevatedButton.styleFrom(
                      // Usamos a cor de "acento" do tema, que definimos como vermelho.
                      backgroundColor: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}