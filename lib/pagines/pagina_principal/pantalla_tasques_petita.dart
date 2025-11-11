import 'package:app_tasques/colors.app.dart';
import 'package:flutter/material.dart';

class PantallaTasquesPetita extends StatelessWidget {
  const PantallaTasquesPetita({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.colorPrimari,
      appBar: AppBar(
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.person, color: Colors.white),
          ),
        ],
        title: Center(
          child: Text("hola", style: TextStyle(color: Colors.white)),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            shape: const CircleBorder(),
            onPressed: () {},
            backgroundColor: Colors.deepPurple[300],
            child: Icon(Icons.favorite, color: Colors.white),
          ),
          FloatingActionButton(
            shape: const CircleBorder(),
            onPressed: () {},
            backgroundColor: Colors.deepPurple[300],
            child: Icon(Icons.favorite, color: Colors.white),
          ),
        ],
      ),
      body: Center(child: Text("pantalla Petita")),
    );
  }
}
