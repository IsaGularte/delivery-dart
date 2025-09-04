import 'package:flutter/material.dart';
import 'pizza_page.dart';

class RestaurantsPage extends StatelessWidget {
  const RestaurantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      appBar: AppBar(
        title: const Text("Principais sugestões"),
        backgroundColor: Colors.red,
      ),
      body: ListView.builder(
        itemCount: 6,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  "https://img.freepik.com/fotos-premium/pizza-de-calabresa-com-mussarela-e-cebola_123827-22743.jpg",
                  width: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: const Text("Pizza de Calabresa"),
              subtitle: const Text("Calabresa, queijo, temperos..."),
              trailing: const Text("R\$ 59,90"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PizzaPage()),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
