import 'package:app_tasques/colors.app.dart';
import 'package:flutter/material.dart';

class TextfieldPersonalitzat extends StatelessWidget {
  final TextEditingController controllerTitol;
  const TextfieldPersonalitzat({
    super.key,
    required this.controllerTitol,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controllerTitol,
      cursorColor: ColorsApp.colorPrimari,
      cursorWidth: 2,
      style: TextStyle(
        color: ColorsApp.colorRosa,
        fontSize: 18,
        fontStyle: FontStyle.italic,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        hint: Row(
          children: [
            Icon(Icons.edit, color: ColorsApp.colorSecundari,),
            Text(
              "introdueix la teva tasca",
              style: TextStyle(
                color: ColorsApp.colorPrimari,
                fontSize: 18,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        filled: true,
        fillColor: ColorsApp.colorBlanc,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: ColorsApp.grocClar, width: 2,),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: ColorsApp.colorRosa, width: 3,)
        ),
      ),
    );
  }
}
