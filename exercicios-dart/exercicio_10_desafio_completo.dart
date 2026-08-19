enum StatusJogo { agendado, confirmado, cancelado, finalizado }

class Partida {
  String id;
  String timeCasa;
  String timeVisitante;
  int semana;
  double precoIngressoMedio;
  num capacidadeEstadio;
  DateTime dataHora;
  StatusJogo status;
  String? observacoesTransmissao;

  Partida({
    required this.id,
    required this.timeCasa,
    required this.timeVisitante,
    required this.semana,
    required this.precoIngressoMedio,
    required this.capacidadeEstadio,
    required this.dataHora,
    required this.status,
    this.observacoesTransmissao,
  });
}

void main() {
  Set<String> estilosTaticosUnicos = {
    'West Coast Offense',
    'Cover 3 Defense',
    'Blitz Heavy',
    'Spread Offense',
  };

  Map<String, dynamic> dadosTorcedorVIP = {
    'nome': 'John Elway',
    'ingresso': 'Camarote 10',
    'telefone': '+55 11 98765-4321',
  };

  List<Partida> calendarioJogos = [
    Partida(
      id: 'J01',
      timeCasa: 'Kansas City Chiefs',
      timeVisitante: 'San Francisco 49ers',
      semana: 1,
      precoIngressoMedio: 450.50,
      capacidadeEstadio: 76416,
      dataHora: DateTime(2026, 9, 10, 21, 00),
      status: StatusJogo.agendado,
      observacoesTransmissao: 'Transmissão nacional em horário nobre (TNF)',
    ),
    Partida(
      id: 'J02',
      timeCasa: 'Green Bay Packers',
      timeVisitante: 'Chicago Bears',
      semana: 1,
      precoIngressoMedio: 320.00,
      capacidadeEstadio: 81441,
      dataHora: DateTime(2026, 9, 13, 15, 00),
      status: StatusJogo.agendado,
    ),
  ];

  print('=== RELATÓRIO INICIAL DA NFL ===\n');

  calendarioJogos[0].status = StatusJogo.confirmado;
  calendarioJogos[1].status = StatusJogo.cancelado;

  int quantidadeJogos = calendarioJogos.length;

  double somaValores = calendarioJogos.fold(
    0.0,
    (sum, partida) => sum + partida.precoIngressoMedio,
  );

  var resumoDestaque = (
    partida:
        '${calendarioJogos[0].timeCasa} vs ${calendarioJogos[0].timeVisitante}',
    valor: calendarioJogos[0].precoIngressoMedio,
  );

  print('Quantidade de jogos: $quantidadeJogos');
  print(
    'Soma dos valores médios de ingressos: R\$ ${somaValores.toStringAsFixed(2)}',
  );

  print('\nStatus de cada jogo:');
  for (var jogo in calendarioJogos) {
    print(
      '- ${jogo.timeCasa} x ${jogo.timeVisitante}: [${jogo.status.name.toUpperCase()}]',
    );
    String obs = jogo.observacoesTransmissao ?? 'não informado';
    print('  Obs: $obs');
  }

  print('\nEstilos táticos únicos no playbook (Set):');
  for (var estilo in estilosTaticosUnicos) {
    print('- $estilo');
  }

  print('\nDados do Torcedor VIP (Map):');
  print('Nome: ${dadosTorcedorVIP['nome']}');
  print('Setor: ${dadosTorcedorVIP['ingresso']}');

  String telefoneTorcedor = dadosTorcedorVIP['telefone'] ?? 'não informado';
  print('Telefone do torcedor: $telefoneTorcedor');

  print('\n--- DESTAQUE DA RODADA (Record) ---');
  print('Partida em Destaque: ${resumoDestaque.partida}');
  print(
    'Valor Base do Ingresso: R\$ ${resumoDestaque.valor.toStringAsFixed(2)}',
  );
}
