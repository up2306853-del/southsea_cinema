import 'dart:nativewrappers/_internal/vm/bin/vmservice_io.dart';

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

  Future<void> _createDB(Database db, int version) async {
    await createTables(db, version);

    await db.insert('orders', <String, Object?>{
      'booking_number': 1003,
      'summary': '2 * tickets',
      'total': 15.00,
      'date': '18/04/2026 12:45',
    });

    await db.insert('orders', <String, Object?>{
      'booking_number': 1002,
      'summary': '1 * ticket',
      'total': 7.50,
      'date': '02/03/2026 18:10',
    });

    await db.insert('orders', <String, Object?>{
      'booking_number': 1001,
      'summary': '3 * tickets',
      'total': 22.50,
      'date': '11/01/2026 13:02',
    });
  }

  Future<int> insertOrder(OrderRecord order) async {
    final Database db = await database;
    final int id = await db.insert('orders', order.toMap());
    return id;
  }  
}