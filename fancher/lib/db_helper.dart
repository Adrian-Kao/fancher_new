import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'models/activity.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'fancher_activities.db');

    // Delete the database to start fresh each time
    await deleteDatabase(path);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE activities(
        id TEXT PRIMARY KEY,
        type TEXT,
        title TEXT,
        subtitle TEXT,
        displayDate TEXT,
        imageUrl TEXT,
        performanceTime INTEGER,
        bookingTime INTEGER,
        location TEXT,
        isAsset INTEGER
      )
    ''');

  }

  Future<void> insertActivity(Map<String, dynamic> activityMap) async {
    final db = await database;
    await db.insert(
      'activities',
      activityMap,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getActivities() async {
    final db = await database;
    return await db.query('activities');
  }

  Future<void> deleteActivity(String id) async {
    final db = await database;
    await db.delete(
      'activities',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
