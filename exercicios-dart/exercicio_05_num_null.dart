void main() {
  num registro = 10;
  print('Registro (inteiro): $registro');

  registro = 10.5;
  print('Registro (decimal): $registro');

  String? telefone;
  String? observacoes = 'Consulta de rotina';

  print('Telefone: ${telefone ?? 'não informado'}');

  if (observacoes != null) {
    print('Tamanho do texto de observações: ${observacoes.length} caracteres');
  }
}
