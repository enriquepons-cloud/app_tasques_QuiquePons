import 'package:app_tasques/data/repositori_tasca.dart';
import 'package:app_tasques/data/tasca.dart';
import 'package:app_tasques/pagines/pagina_principal/pantalla_tasques_gran.dart';
import 'package:app_tasques/pagines/pagina_principal/pantalla_tasques_mitjana.dart';
import 'package:app_tasques/pagines/pagina_principal/pantalla_tasques_petita.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

Future<void> main() async{
  //per provar hive en web, cal obrir-ho sempre al mateix port
//flutter run -d --web-port 
// inicialitzar hive
  WidgetsFlutterBinding.ensureInitialized();
//El metode per inicialtizar hive, es crida amb await.
//aixo fa que el metode main hagi de ser async.
// el tipus de retorn, Future<void>.
// al fer servir metodes amb await, abans fer el .ensureInitialized().
  await Hive.initFlutter();

  //fem que faci servir l'adaptador de la classe Tasca (arxiu tasca.g.dart).
  Hive.registerAdapter(TascaAdapter());

await Hive.openBox<List<dynamic>>(RepositoriTasca.nomBoxtasca);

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
