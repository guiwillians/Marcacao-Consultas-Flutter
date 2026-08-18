void main() {
  int idPaciente = 1;
  int idMedico = 10;
  int idConsulta = 2;
  int idadePaciente = 70;
  int quantidadeConsultasMes = 1;

  int somaIds = idPaciente + idMedico;
  int proximaConsulta = idConsulta + 1;
  int dobroConsulta = quantidadeConsultasMes * 2;

  print(somaIds);
  print(proximaConsulta);

  if (idadePaciente >= 60) {
    print("Paciente Prioritário");
  } else {
    print("Paciente comum");
  }

  print(dobroConsulta);
}
