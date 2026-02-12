import 'package:meta/meta.dart';
// @required foi depreciado, serviria justamente para inserir o decorator @required definir como required
//import 'package:meta/meta.dart as teste;
// usar como teste.xxxx, caso esteja havendo conflito de código
//import 'package:meta/meta.dart show required;
//para utilizar apenas o required desta lib
import 'dart:convert';

String name2 = 'Rafx'; //atribuindo valor
var name3 = 'rafx01'; //menos verboso
final name4 = 'rafx02'; // essa variável não pode ser reatribuída

//type dynamic é semelhante ao any do TS

bool isEven(n1) {
  return n1;
}

int sum(int n1, [int? n2]) {
  //definindo n2 como nullable
  return n1 + (n2 ?? 5); //atribuindo valor 5 ao n2 caso ele seja nulo
}

int sum2({required int n1, required int n2}) {
  //definindo nomes para os parâmetros
  return (n1 + n2);
}

int sum3(int n1, int n2) => n1 + n2;
//caso a instrução consiga ser feita em uma só linha

@sealed //impede que essa classe seja herdada
class UserModel {
  final String name;
  final String surname;
  final String fullName;

  UserModel(this.name, this.surname) : fullName = '$name $surname';
}

@immutable //impede que essa classe seja mutável
class UserModel2 {
  final String name = '';
  final String surname = '';
}

//void se trata de uma função que não possui retorno
void main() {
  print(isEven(1.isEven));

  var result = sum2(n1: 5, n2: 10);
  print(result);
}
