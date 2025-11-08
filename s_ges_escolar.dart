abstract class MiembroDeLaComunidad {
  String nombre;
  int edad;

  MiembroDeLaComunidad(this.nombre, this.edad);

  void presentarse();
}

class Estudiante extends MiembroDeLaComunidad {
  String grado;
  String _idEstudiante;

  Estudiante(String nombre, int edad, this.grado, this._idEstudiante)
      : super(nombre, edad);

  String get idEstudiante {
    return "ID-EST-$_idEstudiante";
  }

  @override
  void presentarse() {
    print("Hola, soy el estudiante $nombre, tengo $edad años y estoy en $grado.");
  }
}

class Profesor extends MiembroDeLaComunidad {
  String materia;

  Profesor(String nombre, int edad, this.materia) : super(nombre, edad);

  @override
  void presentarse() {
    print("Buenos días, soy el profesor $nombre, tengo $edad años y enseño $materia.");
  }
}

void main() {
  List<MiembroDeLaComunidad> miembros = [];

  miembros.add(Estudiante("Ana", 16, "10mo Grado", "001"));
  miembros.add(Estudiante("Carlos", 17, "11mo Grado", "002"));
  miembros.add(Profesor("Luis", 40, "Matemáticas"));

  for (var miembro in miembros) {
    miembro.presentarse();
    if (miembro is Estudiante) {
      print("Su identificación es: ${miembro.idEstudiante}");
    }
    print("");
  }
}
