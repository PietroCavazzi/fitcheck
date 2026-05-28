import 'package:projeto_final/model/database.dart';
import 'package:projeto_final/model/treino.dart';
import 'package:flutter/material.dart';

class TrainingPage extends StatefulWidget {
  const TrainingPage({super.key});

  @override
  State<TrainingPage> createState() => _TrainingPageState();
}

class _TrainingPageState extends State<TrainingPage> {

  final TextEditingController _nomeController =
      TextEditingController();

  final TextEditingController _seriesController =
      TextEditingController();

  final TextEditingController _repeticoesController =
      TextEditingController();

  int? selectedItem;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Treinos"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.save),

        onPressed: () async {

          Treino treino = Treino(
          id: selectedItem,
          name: _nomeController.text,
          series: int.tryParse(_seriesController.text) ?? 0,
          repeticoes: _repeticoesController.text,
        );

          if (selectedItem != null) {

            await DatabaseHelper.instance
                .updateTreino(treino);

          } else {

            await DatabaseHelper.instance
                .addTreino(treino);
          }

          setState(() {

            selectedItem = null;

            _nomeController.clear();
            _seriesController.clear();
            _repeticoesController.clear();
          });
        },
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),

            child: Column(
              children: [

                TextField(
                  controller: _nomeController,

                  decoration: const InputDecoration(
                    labelText: "Nome do treino",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: _seriesController,
                  keyboardType: TextInputType.number,

                  decoration: const InputDecoration(
                    labelText: "Séries",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: _repeticoesController,

                  decoration: const InputDecoration(
                    labelText: "Repetições",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Treino>>(
              future: DatabaseHelper.instance
                  .getTreinos(),

              builder: (context, snapshot) {

                  if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                

                if (snapshot.data!.isEmpty) {

                  return const Center(
                    child: Text("Não há treinos"),
                  );
                }

                return ListView.builder(

                  itemCount: snapshot.data!.length,

                  itemBuilder: (context, i) {

                    Treino treino =
                        snapshot.data![i];

                    return Card(

                      child: ListTile(

                        leading: Text(
                          treino.id.toString(),
                        ),

                        title: Text(
                          treino.name,
                        ),

                        subtitle: Text(
                          "Séries: ${treino.series} | Repetições: ${treino.repeticoes}",
                        ),

                        onTap: () {

                          setState(() {

                            selectedItem =
                                treino.id;

                            _nomeController.text =
                                treino.name;

                            _seriesController.text =
                                treino.series.toString();

                            _repeticoesController.text =
                                treino.repeticoes ?? "";
                          });
                        },

                        onLongPress: () async {

                          await DatabaseHelper.instance
                              .removeTreino(
                                  treino.id!);

                          setState(() {});
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}