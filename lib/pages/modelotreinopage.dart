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
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "TREINO A",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),

              SizedBox(height: 10),

              Text("AGACHAMENTO - 4x8"),
              Text("AGACHAMENTO UNIPODAL TRX - 4x6"),
              Text("AVANÇO (PASSADA) - 4x8"),
              Text("EXTENSORA - 4x6"),
              Text("AGACHAMENTO SUMO - 4x8"),
              Text("CADEIRA ADUTORA - 4x6"),
              Text("ABD. INSISTÊNCIA - 4xMÁX"),
              Text("ABD. RETO TOTAL PRANCHA - 4xMÁX"),

              SizedBox(height: 25),

              Text(
                "TREINO B",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),

              SizedBox(height: 10),

              Text("FLEXORA DEITADA - 4x8"),
              Text("LEG 45° POSTERIOR - 4x6"),
              Text("STIFF - 4x8"),
              Text("ELEVAÇÃO QUADRIL UNILATERAL - 4x8"),
              Text("GLÚTEO GRAVITON - 4x8"),
              Text("GLÚTEO FLEXIONADO - 4x8"),
              Text("PANTURRILHA MÁQUINA - 4x15"),
              Text("PANTURRILHA UNILATERAL ANILHA - 4x15"),
              Text("ABD. CORTADO POLIA MÉDIA - 4x15"),
              Text("ABD. LATERAL ANILHA - 4x12"),

              SizedBox(height: 25),

              Text(
                "TREINO C",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),

              SizedBox(height: 10),

              Text("SUPINO RETO - 4x8"),
              Text("VOADOR - 4x6"),
              Text("REMADA UNILATERAL - 4x8"),
              Text("PUXADOR FRENTE - 4x6"),
              Text("DESENVOLVIMENTO - 4x8"),
              Text("ROSCA DIRETA HALTERES - 4x8"),
              Text("TRÍCEPS ARREMESSO - 4x8"),
              Text("EXTENSÃO TRONCO CHÃO - 4x10"),

            ],
          ),
        ),
      ),
    );
  }
}