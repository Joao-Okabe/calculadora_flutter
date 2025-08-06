import 'package:flutter/material.dart';
import 'package:calculadora_spfc/controllers/controllers.dart';

class NumberBox extends StatelessWidget {
  final HomeControllers controllers;

  const NumberBox({
    super.key,
    required this.controllers,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: controllers.caixa1,
          decoration: const InputDecoration(
            labelText: 'Número 1',
            labelStyle: TextStyle(color: Colors.red),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: controllers.caixa2,
          decoration: const InputDecoration(
            labelText: 'Número 2',
            labelStyle: TextStyle(color: Colors.red),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 40),
        TextField(
          controller: controllers.resultado,
          readOnly: true,
          decoration: const InputDecoration(
            labelText: 'Resultado',
            labelStyle: TextStyle(color: Colors.red),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
