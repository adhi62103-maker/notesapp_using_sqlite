import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper instence = DBHelper._init();
  static Database? _database;
  DBHelper._init();
  Future<Database> get databases async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB("notesDB");
    return _database!;
  }

  Future<Database> _initDB(String filename) async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath, filename);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE notes (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          descrption TEXT
        )
      ''');
      },
    );
  }

  Future<void> insertnote(String title, String description) async {
    final db = await databases;
    await db.insert("notes", {'title': title, 'descrption': description});
  }

  Future<List<Map<String, dynamic>>> getnotes() async {
    final db = await databases;
    return await db.query("notes");
  }

  Future<void> updatenote(int id, String title, String descrption) async {
    final db = await databases;
    await db.update(
      "notes",
      {'title': title, 'descrption': descrption},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<void> deletenote(int id) async {
    final db = await databases;
    await db.delete("notes", where: "id = ?", whereArgs: [id]);
  }
}
