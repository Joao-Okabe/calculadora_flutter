import 'package:flutter/material.dart';

class HomeControllers {
  late TextEditingController caixa1 = TextEditingController();
  late TextEditingController caixa2 = TextEditingController();
  late TextEditingController resultado = TextEditingController();

  HomeControllers() {
    caixa1 = TextEditingController();
    caixa2 = TextEditingController();
    resultado = TextEditingController();
  }

  void soma() {
    double num1 = double.tryParse(caixa1.text) ?? 0.0;
    double num2 = double.tryParse(caixa2.text) ?? 0.0;
    resultado.text = (num1 + num2).toString();
  }

  void subtracao() {
    double num1 = double.tryParse(caixa1.text) ?? 0.0;
    double num2 = double.tryParse(caixa2.text) ?? 0.0;
    resultado.text = (num1 - num2).toString();
  }

  void multiplicacao() {
    double num1 = double.tryParse(caixa1.text) ?? 0.0;
    double num2 = double.tryParse(caixa2.text) ?? 0.0;
    resultado.text = (num1 * num2).toString();
  }

  void divisao() {
    double num1 = double.tryParse(caixa1.text) ?? 0.0;
    double num2 = double.tryParse(caixa2.text) ?? 1.0;
    resultado.text = num2 != 0 ? (num1 / num2).toString() : 'Erro';
  }

  void dispose() {
    caixa1.dispose();
    caixa2.dispose();
    resultado.dispose();
  }
}
