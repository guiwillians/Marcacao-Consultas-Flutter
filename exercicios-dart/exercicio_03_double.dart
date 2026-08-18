void main(){double V1 = 23.4;
double V2 = 76.3;
double V3 = 12.2;

double media = (V1 + V2 + V3) / 3;


double somaValores = V1 + V2 + V3;

double desconto = (V1 + V2 + V3) * 10 / 100;
double valorFinal = somaValores - desconto;

print ("Soma dos valores: R\$ ${somaValores.toStringAsFixed(2)}");
print('Média das consultas: R\$ ${media.toStringAsFixed(2)}');
print('Menos 10% de desconto: R\$ ${valorFinal.toStringAsFixed(2)}');
}