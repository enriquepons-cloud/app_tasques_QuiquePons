import 'package:hive/hive.dart';

part 'tasca.g.dart';

@HiveType(typeId: 0) //pot anar de 0 a 255.
class Tasca extends HiveObject {
  
  @HiveField(0)
  String titol;

  @HiveField(1)
  bool completada;

  Tasca({
    required this.titol,
    this.completada = false, // Es creen amb el checkbox no marcat
  });
}
