import 'dart:io';

void main() {
  double saldo = 0;
  int opcao = 0;

  print('=== MEU GERENCIADOR FINANCEIRO ===');

  while (opcao != 4) {
    print('\n1 - Registrar receita');
    print('2 - Registrar despesa');
    print('3 - Consultar saldo');
    print('4 - Sair');

    stdout.write('Escolha uma opção: ');
    opcao = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (opcao == 1 || opcao == 2) {
      stdout.write('Digite o valor: R\$ ');
      double valor = double.tryParse(
        (stdin.readLineSync() ?? '').replaceAll(',', '.')
      ) ?? 0;

      if (valor <= 0) {
        print('Digite um valor válido!');
      } else if (opcao == 1) {
        saldo += valor;
        print('Receita registrada com sucesso!');
      } else {
        saldo -= valor;
        print('Despesa registrada com sucesso!');
      }
    } else if (opcao == 3) {
      print('Saldo atual: R\$ ${saldo.toStringAsFixed(2)}');
    } else if (opcao == 4) {
      print('Programa encerrado!');
    } else {
      print('Opção inválida!');
    }
  }
}
