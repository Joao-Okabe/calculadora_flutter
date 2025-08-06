import 'package:flutter/material.dart';
import 'package:calculadora_spfc/controllers/controllers.dart';
import 'package:calculadora_spfc/components/numberbox.dart';

class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key});

  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  final HomeControllers controllers = HomeControllers();

  @override
  void dispose() {
    controllers.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: Colors.grey,
        leading: Image.asset("assets/images/spfclogo.png"),
        title: const Text(
          "Calculadora do SPFC", 
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        toolbarHeight: 90,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 40),
            NumberBox(controllers: controllers),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector( // soma
                  onTap: () {
                    controllers.soma();
                  },
                  child: Container(
                    height: 70,
                    width: 70,
                    color: Colors.red,
                    child: const Center(
                      child: Text(
                        "+",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    controllers.subtracao();
                  },
                  child: Container( // subtracao
                    height: 70,
                    width: 70,
                    color: Colors.red,
                    child: const Center(
                      child: Text(
                        "-",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    controllers.multiplicacao();
                  },
                  child: Container(
                    height: 70,
                    width: 70,
                    color: Colors.red,
                    child: const Center(
                      child: Text(
                        "*",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    controllers.divisao();
                  },
                  child: Container(
                    height: 70,
                    width: 70,
                    color: Colors.red,
                    child: const Center(
                      child: Text(
                        "/",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}