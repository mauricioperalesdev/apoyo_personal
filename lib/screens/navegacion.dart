import 'package:flutter/material.dart';

import 'inicio.dart';
import 'pantallas.dart';

class NavegacionPantalla extends StatefulWidget {
  final String? uid;

  const NavegacionPantalla({
    super.key,
    this.uid,
  });

  @override
  State<NavegacionPantalla> createState() =>
      _NavegacionPantallaState();
}

class _NavegacionPantallaState extends State<NavegacionPantalla> {
  int _indiceActual = 0;

  void _irA(int indice) {
    setState(() {
      _indiceActual = indice;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pantallas = [
      InicioPantalla(
        key: ValueKey('inicio_${widget.uid}'),
        onNavegar: _irA,
      ),
      ObjetivosPantalla(
        key: ValueKey('objetivos_${widget.uid}'),
      ),
      SustanciasPantalla(
        key: ValueKey('sustancias_${widget.uid}'),
      ),
      ComunidadPantalla(
        key: ValueKey('comunidad_${widget.uid}'),
      ),
      ConfiguracionPantalla(
        key: ValueKey('configuracion_${widget.uid}'),
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _indiceActual,
        children: pantallas,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceActual,
        onTap: _irA,
        type: BottomNavigationBarType.fixed,

        backgroundColor: const Color(0xFF21452C),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,

        selectedFontSize: 11,
        unselectedFontSize: 10,
        iconSize: 24,

        showSelectedLabels: true,
        showUnselectedLabels: true,

        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
        ),

        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.normal,
        ),

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.track_changes),
            label: 'Objetivos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Información',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Comunidad',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'Más',
          ),
        ],
      ),
    );
  }
}