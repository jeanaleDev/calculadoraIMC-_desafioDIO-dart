import 'dart:io';

import 'package:imcfinal/class.pessoa.dart';

void main(List<String> arguments) {
  print("=== Cadastro de Pessoa ===");

  stdout.write("Digite seu nome: ");
  String nome = stdin.readLineSync() ?? "sem nome";

  stdout.write("Digite seu peso (kg): ");
  double peso = double.parse(stdin.readLineSync() ?? "0");

  stdout.write("Digite sua altura (m): ");
  double altura = double.parse(stdin.readLineSync() ?? "0");
  Pessoa pessoa = Pessoa(nome, altura, peso);

  print("\n=== Resultados ===");
  print("Nome: ${pessoa.nome}");
  pessoa.imprimirResultado();
}
