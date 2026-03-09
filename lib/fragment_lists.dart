import 'package:flutter/material.dart';
import 'colors.dart';

class FragmentLists extends StatelessWidget {
  const FragmentLists({super.key});

  // Simulamos una lista de datos
  final List<String> _items = const [
    "Revisar código QA",
    "Estudiar Distributed Systems",
    "Proyecto Lado a Lado",
    "Avances de Research Flow",
    "Reunión IPN",
    "Practicar Android Studio"
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Listas (ListView.builder)",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: purpuraOscuroTexto),
          ),
          const SizedBox(height: 8),
          const Text(
            "Las listas permiten mostrar colecciones de datos eficientemente.",
            style: TextStyle(fontSize: 14, color: purpuraOscuroTexto),
          ),
          const SizedBox(height: 20),

          // Aquí empieza la magia del ListView.builder
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                return Card(
                  color: blancoPuro,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: lilaAcentoBarra,
                      child: Icon(Icons.task, color: purpuraOscuroTexto),
                    ),
                    title: Text(_items[index], style: const TextStyle(color: purpuraOscuroTexto)),
                    subtitle: const Text("Elemento de lista"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}