import 'package:flutter/material.dart';
import 'package:projeto_final/pages/userpage.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: UserPage(),
      appBar: AppBar(
        title:Row( 
    children: [
      Image.asset(
        'image/logo.png',
        height: 65,
      ),
      SizedBox(width: 10),
      Text("FitCheck"),
    ],
  ),
        backgroundColor: const Color.fromARGB(255, 126, 57, 52),
      ),
      body: const Padding(
        padding: EdgeInsets.only(
          top: 20,
          left: 30,
          right: 30,
          bottom: 5,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Bem-vindo ao FitCheck!",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Começe a sua jornada fitness hoje mesmo. "
              "Aqui temos plataformas especializadas para cada fim de treino, "
              "seja para hipertrofia, emagrecimento ou resistência. "
              "Explore nossos treinos personalizados e alcance seus objetivos "
              "de forma eficiente e saudável.",

              style: TextStyle(
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
