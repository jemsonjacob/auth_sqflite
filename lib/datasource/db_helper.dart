//All methods of SQLite called here

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sql_authapp/constants/db_constants.dart';
import 'package:sql_authapp/model/usermodel.dart';

class DatabaseHelper {
  DatabaseHelper._();
  //singleton Only one object will exists
  static final DatabaseHelper instance = DatabaseHelper._();
  //db varaible initially null
  static Database? _database;

  //check if databese created?
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initializeDatabase();
    return _database!;
  }

  //initialize db
  Future<Database> _initializeDatabase() async {
    final dbPath = await getDatabasesPath();
    //path will be c:abc/data/auth.db
    final path = join(dbPath, 'auth.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  //create table  users
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
    CREATE TABLE users(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      username TEXT NOT NULL,
      email TEXT NOT NULL UNIQUE,
      password TEXT NOT NULL
    )
  ''');
  }

  //insert user to table
  Future<int> insertUser(UserModel user) async {
    final db = await database;

    return await db.insert(
      DbConstants.usersTable,
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm
          .abort, //if user register with same email , sql will throw error & abort insert
    );
  }

  // get by user by email
  Future<UserModel?> getUserByEmail(String email) async {
    final db = await database;
    final user = await db.query(
      // it is same as SELECT * FROM users WHERE email = ?;
      DbConstants.usersTable,
      where: 'email = ?',
      whereArgs: [email], //[] protects against SQL injection
    );
    if (user.isEmpty) return null;
    return UserModel.fromMap(user.first); //return a user model
  }
}
