class Treino {
  final int? id;
  final String name;
  final int? series;
  final String? repeticoes;

  Treino({
    this.id,
    required this.name,
    this.series,
    this.repeticoes,
  });

  factory Treino.fromMap(Map<String, dynamic> dataMap) {
    return Treino(
      id: dataMap['id'],
      name: dataMap['name'],
      series: dataMap['series'],
      repeticoes: dataMap['repeticoes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'series': series,
      'repeticoes': repeticoes,
    };
  }
}