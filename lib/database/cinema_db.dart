import 'package:flutter/cupertino.dart';
import 'package:path/path.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:sqflite/sqflite.dart';

class CinemaDatabase {
  CinemaDatabase._internal();

  static final CinemaDatabase instance = CinemaDatabase._internal();

  static Database? _database;

  void setDatabase(Database? db) {
    _database = db;
  }

  Future<Database> get database async {
    final Database? cachedDatabase = _database;
    if (cachedDatabase != null) {
      return cachedDatabase;
    }
    final Database db = await _initDB('movie_data.db');
    _database = db;
    return db;
  }

  Future<Database> _initDB(String filename) async {
    final String folder = await getDatabasesPath();
    final String filepath = join(folder, filename);
    final Database db = await openDatabase(
      filepath,
      version: 1,
      onCreate: _createDB,
    );
    return db;
  }

  
}