import 'dart:io';

void main(){

  String? opc = '';

  while(opc!='0'){
    print("=== CALCULADORA ===");
    print("Informe o valor 1: ");
    double? num1 = double.parse(stdin.readLineSync()!);

    print("Informe o valor 2: ");
    double? num2 = double.parse(stdin.readLineSync()!); 

    print("1 - Somar");
    print("2 - Subtrair");
    print("3 - Multiplicar");
    print("4 - Dividir");
    print("0 - Sair");
    print("Digite a operação que deseja fazer: ");
    opc = stdin.readLineSync();

    switch(opc){
      case '1':
        print("Resultado: ${soma(num1,num2)}");
        break;
      case '2':
        print("Resultado: ${subtracao(num1,num2)}");
        break;
      case '3':
        print("${multiplicacao(num1,num2)}");
        break;
      case '4':
        print("Resultado: ${divisao(num1,num2)}");
        break;
      case '0':
        print("Encerrando...");

      default:
        print('Opção inválida...');
        break;
    }
  }
  
}

double soma(num1, num2){
  return num1 + num2;
}

double subtracao(num1,num2){
  return num1 - num2;
}

double multiplicacao(num1,num2){
  return num1 * num2;
}

double? divisao(double num1,double num2){
  try {
    if(num2==0){
      throw Exception('Erro: não é possível dividir por zero.');
    }
    return num1 / num2;
  } catch (error) {
    print('Erro: não é possível dividir por zero.');
  }
}