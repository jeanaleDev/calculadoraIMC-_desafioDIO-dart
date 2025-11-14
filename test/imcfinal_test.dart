import 'package:imcfinal/class.pessoa.dart';
import 'package:test/test.dart';

void main() {
  group('Pessoa - Tratamento de exceções', () {
    test('Deve lançar ArgumentError se altura ou peso for zero/negativo', () {
      final pessoa = Pessoa("Inválido", 0.0, 80.0);
      expect(
        () => pessoa.calcularimc(),
        throwsA(isA<ArgumentError>()),
        reason: 'O cálculo deve falhar quando a altura é zero',
      );
    });
  });
}
