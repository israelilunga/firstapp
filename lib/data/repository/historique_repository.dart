import 'package:firstapp/data/models/historique_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Seul fichier qui connaît sqflite.
class HistoriqueRepository {
  static Future<Database>? _db;

  Future<Database> get _base => _db ??= _ouvrir();

  Future<Database> _ouvrir() async => openDatabase(
    join(await getDatabasesPath(), 'imc.db'),
    version: 1,
    onCreate: (db, _) => db.execute(
      'CREATE TABLE historique('
          'id INTEGER PRIMARY KEY AUTOINCREMENT, '
          'date INTEGER NOT NULL, '
          'masse REAL NOT NULL, '
          'taille REAL NOT NULL)',
    ),
  );

  Future<void> ajouter(HistoriqueModel entree) async =>
      (await _base).insert('historique', entree.toMap());

  Future<List<HistoriqueModel>> lister() async {
    final lignes =
    await (await _base).query('historique', orderBy: 'date DESC');
    return lignes.map(HistoriqueModel.fromMap).toList();
  }
}

