import 'package:flutter/material.dart';
import 'pizza_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: const [
                      Text("Romano´s",
                          style: TextStyle(
                              fontSize: 28, fontWeight: FontWeight.bold)),
                      Text("Pizzaria Italiana",
                          style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text("Principais sugestões",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const PizzaPage()),
                        );
                      },
                      child: Container(
                        width: 160,
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.green),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                                child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(12)),
                                    child: Image.network(
                                      "https://img.freepik.com/fotos-premium/pizza-de-calabresa-com-mussarela-e-cebola_123827-22743.jpg",
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ))),
                            const Padding(
                              padding: EdgeInsets.all(8),
                              child: Text("Pizza de Calabresa",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(left: 8, bottom: 4),
                              child: Text("R\$ 59,90"),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text("Conheça mais sobre a Romano´s",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(8),
                children: const [
                  CategoryCard("Acompanhamentos & Entradas",
                      "https://cdn-icons-png.flaticon.com/512/1046/1046784.png"),
                  CategoryCard("Pizzas Especiais",
                      "https://cdn-icons-png.flaticon.com/512/1404/1404945.png"),
                  CategoryCard("Bebidas",
                      "https://cdn-icons-png.flaticon.com/512/1046/1046786.png"),
                  CategoryCard("Sobremesas",
                      "https://cdn-icons-png.flaticon.com/512/1046/1046787.png"),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final String img;
  const CategoryCard(this.title, this.img, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(img, width: 60, height: 60),
            const SizedBox(height: 8),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
