import 'package:flutter/material.dart';

class PizzaPage extends StatefulWidget {
  const PizzaPage({super.key});

  @override
  State<PizzaPage> createState() => _PizzaPageState();
}

class _PizzaPageState extends State<PizzaPage> {
  String tamanhoSelecionado = "Média";
  final List<String> adicionais = [];

  final TextEditingController adicionalController = TextEditingController();

  void adicionarAdicional() {
    if (adicionalController.text.isNotEmpty) {
      setState(() {
        adicionais.add(adicionalController.text);
        adicionalController.clear();
      });
    }
  }

  void removerAdicional(int index) {
    setState(() {
      adicionais.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      appBar: AppBar(
        title: const Text("Pizza de Calabresa"),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              "https://img.freepik.com/fotos-premium/pizza-de-calabresa-com-mussarela-e-cebola_123827-22743.jpg",
              height: 220,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                "Pizza de Calabresa com queijo e temperos especiais.",
                textAlign: TextAlign.center,
              ),
            ),
            const Text("Selecione o tamanho",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: ["Pequena", "Grande", "Família"].map((tamanho) {
                final selecionado = tamanho == tamanhoSelecionado;
                return ChoiceChip(
                  label: Text(tamanho),
                  selected: selecionado,
                  selectedColor: Colors.green,
                  onSelected: (_) {
                    setState(() {
                      tamanhoSelecionado = tamanho;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            const Text("Adicionais",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: adicionalController,
                      decoration: const InputDecoration(
                        hintText: "Ingrediente",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: adicionarAdicional,
                    icon: const Icon(Icons.add, color: Colors.red),
                  )
                ],
              ),
            ),
            Column(
              children: adicionais
                  .asMap()
                  .entries
                  .map(
                    (entry) => ListTile(
                      title: Text(entry.value),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => removerAdicional(entry.key),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade300),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Continuar comprando")),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text("Compra finalizada com sucesso!")));
                    },
                    child: const Text("Finalizar compra")),
              ],
            )
          ],
        ),
      ),
    );
  }
}
