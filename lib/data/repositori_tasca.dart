import 'package:app_tasques/data/tasca.dart';
import 'package:hive/hive.dart';

class RepositoriTasca {
  static const String clauLlistaTasca = "llista_tasca";
  static const String nomBoxtasca = "BoxTasques_app_tasques";

  // metode get

  //el guion bajo de alante quiere decir que es private
  Box<List<dynamic>> _getBox() {
    //retorna la box on hi ha la llista de totes les tasques
    return Hive.box<List<dynamic>>(nomBoxtasca);
  }

  //metode Set.
  Future<void> setBox(List<dynamic> llistaTasca) async {
    //guarda la llista de tasques a la box
    //per operacions que tenen un temps d'espera
    //poden trigar (com accedir a arxius) es fa servir async i await
    //En aquests casos, el tipus de dades de retorn ,ha de ser Future<TipusDada>
    await _getBox().put(clauLlistaTasca, llistaTasca);
  }

  List<dynamic> getLlistaTasca() {
    //retorna la llista de tasques guardada a la box
    return _getBox().get(
      clauLlistaTasca,
      defaultValue: <Tasca>[Tasca(titol: "Exemple de tasca")],
    )!;
  }

  Future<void> afegirTasca(Tasca tascaPerAfegir) async {
    final List<dynamic> llistaTasca = getLlistaTasca();
    llistaTasca.add(tascaPerAfegir);

    await setBox(llistaTasca);
  }

  Future<void> eliminarTasca(int indexTasca) async {
    final List<dynamic> llistaTasca = getLlistaTasca();
    llistaTasca.removeAt(indexTasca);

    await setBox(llistaTasca);
  }
  Future <void> actualitzarTasca(int indexTasca, Tasca tascaActualitzada) async {
    final List<dynamic> llistaTasca = getLlistaTasca();
    llistaTasca[indexTasca] = tascaActualitzada;

    await setBox(llistaTasca);
  }
}
