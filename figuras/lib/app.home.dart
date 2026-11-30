import 'package:figuras/pages/circulo.page.dart';
import 'package:figuras/pages/rectangulo.page.dart';
import 'package:flutter/material.dart';
import 'pages/triangulo.page.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title});

  final String title;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  int pagina = 0;

  final List<Widget> paginas = const [
    TrianguloPage(),
    CirculoPage(),
    RectanguloPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: paginas[pagina],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pagina,
        onTap: (index) {
          setState(() {
            pagina = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.change_history),
            label: "Triangulo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: "Circulo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rectangle_outlined),
            label: "Rectangulo",
          ),
        ],
      ),
    );
  }
}