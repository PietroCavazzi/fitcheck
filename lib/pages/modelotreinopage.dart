import 'package:flutter/material.dart';

class ModeloTreinoPage extends StatelessWidget {
  const ModeloTreinoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modelos de Treino"),
        backgroundColor: const Color.fromARGB(255, 126, 57, 52),
      ),
      body: const Padding(
        padding: EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: 5,
        ),
        child: Center(
          child: Image(
            image: AssetImage('image/treinos.png'),
            width: 370,
            height: 430,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
