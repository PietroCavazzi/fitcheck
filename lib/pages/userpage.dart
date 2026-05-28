import 'package:projeto_final/pages/mensage.dart';
import 'package:flutter/material.dart';
import 'package:projeto_final/pages/trainingpage.dart';
import 'package:projeto_final/pages/modelotreinopage.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color.fromARGB(255, 170, 169, 169),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: <Widget>[
            const SizedBox(height: 30),

            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "https://i.imgur.com/BoN9kdC.png",
              ),
            ),

            const ListTile(
              title: Text("Usuario Teste", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              subtitle: Text("usuario@teste.com", style: TextStyle(fontSize: 12)),
            ),
            
            Divider(color: Colors.white70),

            ListTile(
              leading: const Icon(Icons.email),

              title: const Text(
                "Mensagens",
                style: TextStyle(fontSize: 16),
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MessagePage(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.fitness_center),

              title: const Text(
                "Treinamentos",
                style: TextStyle(fontSize: 16),
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TrainingPage(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.model_training),

              title: const Text(
                "Modelos de Treino",
                style: TextStyle(fontSize: 16),
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ModeloTreinoPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}