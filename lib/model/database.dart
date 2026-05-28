import 'dart:io';

import 'package:projeto_final/model/treino.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
      DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async =>
      _database ??= await _initDatabase();

  Future<Database> _initDatabase() async {
    Directory documentDirectory =
        await getApplicationDocumentsDirectory();

    String path = join(
      documentDirectory.path,
      "treinos.db",
    );

    return await openDatabase(
      path,
      version: 1,

      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE treinos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            series INTEGER,
            repeticoes TEXT
          )
        ''');
      },
    );
  }

  Future<List<Treino>> getTreinos() async {
    Database db = await instance.database;

    var treinos = await db.query(
      "treinos",
      orderBy: "id",
    );

    List<Treino> treinoList =
        treinos.isNotEmpty
            ? treinos.map((t) => Treino.fromMap(t)).toList()
            : [];

    return treinoList;
  }

  Future<int> addTreino(Treino treino) async {
    Database db = await instance.database;

    return await db.insert(
      "treinos",
      treino.toMap(),
    );
  }

  Future<int> removeTreino(int id) async {
    Database db = await instance.database;

    return await db.delete(
      "treinos",
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<int> updateTreino(Treino treino) async {
    Database db = await instance.database;

    return await db.update(
      "treinos",
      treino.toMap(),
      where: "id = ?",
      whereArgs: [treino.id],
    );
  }
}