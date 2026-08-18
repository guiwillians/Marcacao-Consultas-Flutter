void main() {
  String nomePaciente = 'Luize';
  String nomeMedico = 'Guilherme';
  String especialidade = 'Dermatologista';
  String email = "rosaluize@fiap.com";

  
  String frase1 = "Paciente: ${nomePaciente.toUpperCase()} | E-mail: $email | Médico: $nomeMedico | Especialidade: $especialidade";
  String frase2 = "O e-mail possui ${email.length} caracters";

  print(frase1);
  print(frase2);
  print("Validação do símbolo @: ${email.contains('@')}");
}
