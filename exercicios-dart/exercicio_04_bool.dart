void main (){
  bool medicoAtivo = true;
  bool consultaAgendada = true;
  bool pacienteTemTelefone = false;
  bool pagamentoConfirmado = false;
    
  print('Médico ativo? $medicoAtivo');
  print('Consulta confirmada? $consultaAgendada');
  print('Paciente possui telefone? $pacienteTemTelefone');
  print('Pagamento confirmado? $pagamentoConfirmado');

  if(medicoAtivo && consultaAgendada) {
    print('Consulta permitida');
  }else{
    print('Consulta não permitida');
  }

  if(!pacienteTemTelefone){
    print('AVISO! - Contato faltante');
  }

  if(pagamentoConfirmado){
    print('Liberado para consulta');
  } else{
    print('ERROR - Falta de pagamento');
  }
}
