class Clase {
  final String nombre;
  double nota1;
  double nota2;
  double nota3;

  Clase({
    required this.nombre,
    this.nota1 = 0.0,
    this.nota2 = 0.0,
    this.nota3 = 0.0,
  });

  double get promedio => (nota1 + nota2 + nota3) / 3;
}
