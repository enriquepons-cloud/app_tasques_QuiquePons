import 'package:app_tasques/colors.app.dart';
import 'package:app_tasques/components/dialog_nova_tasca.dart';
import 'package:app_tasques/components/item_tasca.dart';
import 'package:app_tasques/data/repositori_tasca.dart';
import 'package:app_tasques/data/tasca.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

class PantallaTasquesPetita extends StatefulWidget {

  const PantallaTasquesPetita({
    super.key

    });

  @override
  State<PantallaTasquesPetita> createState() => _PantallaTasquesPetitaState();
}

class _PantallaTasquesPetitaState extends State<PantallaTasquesPetita> {
  @override
  Widget build(BuildContext context) {
    RepositoriTasca repositoriTasca = RepositoriTasca();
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
            child: ValueListenableBuilder(
              //com tot listener, s'executa sol quan sent que passa algo.
              //En aquest cas es algun cambi en la box
              valueListenable: Hive.box<List<dynamic>>(
                RepositoriTasca.nomBoxtasca,
              ).listenable(),

              // ignore: non_constant_identifier_names
              // el tercer parametre es un widget que podem passar
              // si no es fa servir algun parametre, pero l'hem de rebre se li acostuma  a posar de nom "_". En el nostre cas, no el farem servir.
              // si el fessim servir, seria un widdget, que le podriem utilitzar dins del builder, l'aventatge de passar aquest widget, es qeu no es tornar a constrir quan es crida el builder (que es crida cada vegada qeu hi ha canvis a la llista)
              //Es una opbimització.
              builder: (context, Box<List<dynamic>> boxTasques, _) {
                final llistaTasca = repositoriTasca.getLlistaTasca();
                return ListView.builder(
                  itemCount: llistaTasca.length,
                  itemBuilder: (context, index) {
                    return ItemTasca(
                      valorText: llistaTasca[index].titol,
                      indexTasca: index,
                      valorInicialcheckbox: llistaTasca[index].completada,
                    );
                  },
                );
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

  void obreDialogEditarTasca(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return DialogNovaTasca();
      },
    );
  }
}
