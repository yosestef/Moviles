import 'package:flutter/material.dart';
import 'colors.dart';

class FragmentSelection extends StatefulWidget {
  const FragmentSelection({super.key});

  @override
  State<FragmentSelection> createState() => _FragmentSelectionState();
}

class _FragmentSelectionState extends State<FragmentSelection> {
  bool _switchValue = false;
  bool _isChecked = false;
  int _radioValue = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            "Elementos de Selección",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: purpuraOscuroTexto),
          ),
          const SizedBox(height: 20),
          Card(
            color: blancoPuro,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // 1. Switch
                  SwitchListTile(
                    title: const Text("Activar notificaciones"),
                    value: _switchValue,
                    activeThumbColor: purpuraBotones,
                    onChanged: (val) => setState(() => _switchValue = val),
                  ),
                  const Divider(),
                  // 2. Checkbox
                  CheckboxListTile(
                    title: const Text("Acepto los términos"),
                    value: _isChecked,
                    activeColor: purpuraBotones,
                    onChanged: (val) => setState(() => _isChecked = val!),
                  ),
                  const Divider(),
                  // 3. Radio Buttons
                  const Text("Elige tu tema favorito:"),
                  RadioListTile(
                    title: const Text("Lila Suave"),
                    value: 0,
                    groupValue: _radioValue,
                    activeColor: purpuraBotones,
                    onChanged: (val) => setState(() => _radioValue = val!),
                  ),
                  RadioListTile(
                    title: const Text("Púrpura Intenso"),
                    value: 1,
                    groupValue: _radioValue,
                    activeColor: purpuraBotones,
                    onChanged: (val) => setState(() => _radioValue = val!),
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