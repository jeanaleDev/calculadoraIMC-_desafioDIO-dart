class Pessoa {
  String nome;
  double altura;
  double peso;
  Pessoa(this.nome, this.altura, this.peso);

  double calcularimc() {
    // Trata exceções: Peso e altura devem ser positivos
    if (peso <= 0 || altura <= 0) {
      throw ArgumentError(
        "O peso e a altura devem ser valores positivos e maiores que zero.",
      );
    }
    return peso / (altura * altura);
  }

  void imprimirResultado() {
    try {
      double valorImc = calcularimc();
      print("Seu IMC é: ${valorImc.toStringAsFixed(2)}");

      if (valorImc < 18.5) {
        print("Situação: Abaixo do peso");
      } else if (valorImc >= 18.5 && valorImc < 24.9) {
        print("Situação: Peso normal");
      } else if (valorImc >= 25 && valorImc < 29.9) {
        print("Situação: Sobrepeso");
      } else if (valorImc >= 30 && valorImc < 39.9) {
        print("Situação: Obesidade grau 1 ou 2");
      } else {
        print("Situação: Obesidade grave (Grau 3)");
      }
    } on ArgumentError catch (e) {
      print("ERRO: ${e.message}");
    }
  }
}
