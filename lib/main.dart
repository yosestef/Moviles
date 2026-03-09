import 'package:flutter/material.dart';
import 'colors.dart';
import 'fragment_textfields.dart';
import 'fragment_buttons.dart';
import 'fragment_selection.dart';
import 'fragment_lists.dart';
import 'fragment_info.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: lilaFondoPrincipal,
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _fragments = [
    const FragmentTextFields(),
    const FragmentButtons(),
    const FragmentSelection(),
    const FragmentLists(),
    const FragmentInfo(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Elementos de UI"),
        backgroundColor: lilaAcentoBarra,
      ),
      body: _fragments[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.text_fields), label: 'Texto'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_button), label: 'Botones'),
          BottomNavigationBarItem(icon: Icon(Icons.check_box), label: 'Selección'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Listas'),
          BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'Info'),
        ],
      ),
    );
  }
}