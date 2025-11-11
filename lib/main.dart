import 'package:app_tasques/pagines/pagina_principal/pantalla_tasques_gran.dart';
import 'package:app_tasques/pagines/pagina_principal/pantalla_tasques_mitjana.dart';
import 'package:app_tasques/pagines/pagina_principal/pantalla_tasques_petita.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {

    final bool dispositiuWeb = kIsWeb;

    if (MediaQuery.of(context).size.width < 600) {
      return const MaterialApp(home: PantallaTasquesPetita());
    } else if (MediaQuery.of(context).size.width < 1200) {
      return const MaterialApp(home: PantallaTasquesMitjana());
    } else {
      return const MaterialApp(home: PantallaTasquesGran());
    }
  }
}
