void main() {
  List<String> status = ['agendada', 'confirmada', 'cancelada'];
  List<double> valores = [230.0, 160.0, 570.0];


  print('Primeiro status: ${status[0]}');
  print('Quantidade de status: ${status.length}');

  valores.add(200.0);
  print('Valores após add: $valores');


  List<double> caras = valores.where((v) => v >= 300).toList();

  print('Consultas caras: $caras');
}
