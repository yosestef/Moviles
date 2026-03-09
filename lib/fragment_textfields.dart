import 'package:flutter/material.dart';
import 'colors.dart';

class FragmentTextFields extends StatefulWidget {
  const FragmentTextFields({super.key});

  @override
  State<FragmentTextFields> createState() => _FragmentTextFieldsState();
}

class _FragmentTextFieldsState extends State<FragmentTextFields> {
  final TextEditingController _controller = TextEditingController();
  final String _textoMostrado = "Aquí verás lo que escribas";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Card(
            color: blancoPuro,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: 'Escribe tu nombre',
                      labelStyle: const TextStyle(color: purpuraBotones),
                      // Usamos lilaAcentoBarra, que ya definimos en colors.dart
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: lilaAcentoBarra),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: purpuraBotones),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}