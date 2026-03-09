import 'package:flutter/material.dart';
import 'colors.dart';

class FragmentButtons extends StatefulWidget {
  const FragmentButtons({super.key});

  @override
  State<FragmentButtons> createState() => _FragmentButtonsState();
}

class _FragmentButtonsState extends State<FragmentButtons> {
  String _mensaje = "Presiona un botón...";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Explicación técnica (Requerimiento)
          const Text(
            "Botones: Los botones permiten al usuario realizar acciones inmediatas al interactuar con la interfaz.",
            style: TextStyle(fontSize: 14, color: purpuraOscuroTexto),
          ),
          const SizedBox(height: 20),

          Card(
            color: blancoPuro,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // 1. Botón Normal (ElevatedButton)
                  ElevatedButton(
                    onPressed: () => setState(() => _mensaje = "¡Botón normal presionado!"),
                    style: ElevatedButton.styleFrom(backgroundColor: purpuraBotones, foregroundColor: blancoPuro),
                    child: const Text("Botón Normal"),
                  ),
                  const SizedBox(height: 20),

                  // 2. Botón con Ícono (Equivalente al ImageButton)
                  IconButton(
                    icon: const Icon(Icons.favorite, color: purpuraBotones, size: 40),
                    onPressed: () => setState(() => _mensaje = "¡Me encanta!"),
                  ),

                  const SizedBox(height: 20),

                  // 3. FloatingActionButton (Mini)
                  FloatingActionButton.small(
                    onPressed: () => setState(() => _mensaje = "¡FAB presionado!"),
                    backgroundColor: purpuraBotones,
                    foregroundColor: blancoPuro,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          Text(_mensaje, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: purpuraOscuroTexto)),
        ],
      ),
    );
  }
}