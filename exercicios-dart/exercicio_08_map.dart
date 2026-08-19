void main() {
  Map<String, dynamic> consulta = {
    'id': int,
    'paciente': String,
    'medico': String,
    'valor': double,
    'status': String,
    'telefone': null,
  };

  print(consulta['paciente']);
  print(consulta['medico']);
  print(consulta['valor']);

  consulta['status'] = 'Confirmada';
   consulta['telefone'] = '(11) 94518-3415';

  print(consulta);

  // Percorrendo chaves e valores
  consulta.forEach((chave, valor) {
    print('$chave => $valor');
  });
}
