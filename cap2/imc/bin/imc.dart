import 'package:args/args.dart';
import 'package:imc/imc.dart' as imc;

void main(List<String> arguments) {
  /*
  --idade=17
  --altura=1.72
  --peso=77.7
  */

  final parser = ArgParser()
    ..addOption(
      'altura', // Define an option named 'name'
      abbr: 'a', // Optional abbreviation
      help: 'Altura em metros',
      valueHelp: '1.72', // Help text for the expected value
    )
    ..addOption(
      'idade', // Define an option named 'name'
      abbr: 'i', // Optional abbreviation
      help: 'Idade em anos',
      valueHelp: '33', // Help text for the expected value
    )
    ..addOption(
      'peso', // Define an option named 'name'
      abbr: 'p', // Optional abbreviation
      help: 'Peso em Kg',
      valueHelp: '77.7', // Help text for the expected value
    );

  final results = parser.parse(arguments);
  // Access the value of the 'name' option as a string
  final height = results['altura'] as String;
  final idade = results['idade'] as String;
  final peso = results['peso'] as String;

  print(
    'Resultado: ${imc.calculateIMC(heightMeters: double.parse(height), weightKg: double.parse(peso), age: int.parse(idade))}!',
  );
}
