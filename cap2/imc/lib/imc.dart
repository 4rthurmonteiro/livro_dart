//  Para praticar as estruturas de controle e operadores,
//  crie um programa que calcule o IMC (Índice de Massa Corporal)
//  a partir da altura (em metros), o peso atual (em quilogramas)
//  e a idade de uma pessoa, considerando que existem diferentes
//  tabelas de cálculo para crianças/adolescentes, adultos e idosos.

String calculateIMC({
  required double heightMeters,
  required double weightKg,
  required int age,
}) {
  final imc = weightKg / (heightMeters * heightMeters);
  late final String result;

  if (imc < 17) {
    result = 'Muito abaixo do peso';
  } else if (imc >= 17 && imc < 18.49) {
    result = 'Abaixo do peso';
  } else if (imc >= 18.50 && imc < 24.99) {
    result = 'Peso normal';
  } else if (imc >= 25 && imc < 29.99) {
    result = 'Acima do peso';
  } else if (imc >= 30 && imc < 34.99) {
    result = 'Obesidade I';
  } else if (imc >= 35 && imc < 39.99) {
    result = 'Obesidade II (severa)';
  } else {
    result = 'Obesidade II (mórbida)';
  }

  return result;
}
