import 'package:app_tasques/colors.app.dart';
import 'package:app_tasques/components/dialog_nova_tasca.dart';
import 'package:app_tasques/components/item_tasca.dart';
import 'package:flutter/material.dart';

class PantallaTasquesPetita extends StatelessWidget {
  const PantallaTasquesPetita({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.colorPrimari,
      appBar: AppBar(
        backgroundColor: ColorsApp.colorNegre,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.person, color: ColorsApp.colorBlanc),
          ),
        ],
        title: Center(
          child: Text("hola", style: TextStyle(color: ColorsApp.colorBlanc)),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            shape: CircleBorder(
              side: BorderSide(color: ColorsApp.colorBlanc, width: 2),
            ),
            onPressed: () {},
            backgroundColor: ColorsApp.colorSecundari,
            child: Icon(Icons.favorite, color: ColorsApp.colorBlanc),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            shape: CircleBorder(
              side: BorderSide(color: ColorsApp.colorBlanc, width: 2),
            ),
            onPressed: () {
              obreDialogNovaTasca(context);
            },
            backgroundColor: ColorsApp.colorSecundari,
            child: Icon(Icons.add, color: ColorsApp.colorBlanc),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 2,
            decoration: BoxDecoration(
              color: ColorsApp.colorBlanc,
              boxShadow: [BoxShadow(blurRadius: 2)],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 30,
              itemBuilder: (context, index) {
                return ItemTasca(valorText: index.toString());
              },
            ),
          ),
        ],
      ),
    );
  }

  void obreDialogNovaTasca(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return DialogNovaTasca();
      },
    );
  }
}
