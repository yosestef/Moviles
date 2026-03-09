import 'package:flutter/material.dart';
import 'colors.dart';

class FragmentInfo extends StatelessWidget {
  const FragmentInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              "Elementos de Información",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: purpuraOscuroTexto),
            ),
            const SizedBox(height: 15),
            Card(
              color: blancoPuro,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // 1. ImageView (Usamos un placeholder de imagen)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        'https://picsum.photos/300/200', // Imagen aleatoria bonita
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // 2. TextView (Información)
                    const Text(
                      "Este es un ejemplo de cómo presentar información visual al usuario de manera clara y organizada.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: purpuraOscuroTexto, fontSize: 16),
                    ),

                    const SizedBox(height: 25),

                    // 3. ProgressBar
                    const Text("Estado de carga:", style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(purpuraBotones),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}