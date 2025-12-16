import 'package:app_tasques/colors.app.dart';
import 'package:app_tasques/data/repositori_tasca.dart';
import 'package:app_tasques/data/tasca.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ItemTasca extends StatefulWidget {
  final String valorText;

  final bool valorInicialcheckbox;
  final int indexTasca;

  const ItemTasca({
    super.key,
    this.valorInicialcheckbox = false,
    this.valorText = "",
    required this.indexTasca,
  });

  @override
  State<ItemTasca> createState() => _ItemTascaState();
}

class _ItemTascaState extends State<ItemTasca> {
  late bool valorcheckbox;
  // late: per quan volem declarar una variable, pero encara no sabem el valor.

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    valorcheckbox = widget.valorInicialcheckbox;
    //widget. ho posem per accedir a les variables de la primera classe del stateWidget
  }

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        motion: StretchMotion(),
        children: [
          SlidableAction(
            icon: Icons.edit,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: ColorsApp.colorAcceptar,
            onPressed: (context) {},
          ),

          SlidableAction(
            icon: Icons.delete,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: ColorsApp.colorRefusar,
            onPressed: (context) {
              RepositoriTasca repositoriTasca = RepositoriTasca();
              repositoriTasca.eliminarTasca(widget.indexTasca);
            },
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: ColorsApp.colorSecundari,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Transform.scale(
              scale: 1.2,
              child: Checkbox(
                side: BorderSide(color: ColorsApp.colorBlanc, width: 2),
                shape: CircleBorder(),
                value: valorcheckbox,
                checkColor: ColorsApp.colorRosa,
                activeColor: ColorsApp.colorBlanc,
                hoverColor: ColorsApp.colorPrimari,
                onChanged: (valor) {
                  setState(() {
                    valorcheckbox = valor ?? false;
                  });
                  RepositoriTasca repositoriTasca = RepositoriTasca();
                  Tasca tascaActualitzada = Tasca(
                    titol: widget.valorText,
                    completada: valorcheckbox,
                  );
                  repositoriTasca.actualitzarTasca(
                    widget.indexTasca, tascaActualitzada,
                  );
                },
              ),
            ),
            Text(
              widget.valorText,
              style: TextStyle(
                color: ColorsApp.colorBlanc,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
