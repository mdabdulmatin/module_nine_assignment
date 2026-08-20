import 'package:module_nine_assignment/models/contact_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class DBHelper {
  static const _dbName = 'contacts.db';
  static const _dbVersion = 1;
  static const tableContacts = 'contacts';

  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), _dbName);
    return await openDatabase(path, version: _dbVersion, onCreate: (db, version) async {
      await db.execute('''
          CREATE TABLE $tableContacts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            phone TEXT NOT NULL,
            email TEXT,
            address TEXT,
            isFavorite INTEGER NOT NULL
          )
          ''');
    });
  }

  static Future<int> insertContact(Contact contact) async {
    Database db = await database;
    return await db.insert(tableContacts, contact.toMap());
  }

  static Future<List<Contact>> getAllContacts() async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(tableContacts, orderBy: 'name');
    return List.generate(maps.length, (i) => Contact.fromMap(maps[i]));
  }

  static Future<int> updateContact(Contact contact) async {
    Database db = await database;
    return await db.update(tableContacts, contact.toMap(), where: 'id = ?', whereArgs: [contact.id]);
  }

  static Future<int> deleteContact(int id) async {
    Database db = await database;
    return await db.delete(tableContacts, where: 'id = ?', whereArgs: [id]);
  }

  static Future<List<Contact>> searchContacts(String query) async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableContacts,
      where: 'name LIKE ?',
      whereArgs: ['%$query%'],
      orderBy: 'name',
    );
    return List.generate(maps.length, (i) => Contact.fromMap(maps[i]));
  }

  static Future<List<Contact>> getFavoriteContacts() async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableContacts,
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'name',
    );
    return List.generate(maps.length, (i) => Contact.fromMap(maps[i]));
  }
}