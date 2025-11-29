import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'health_record.dart';

class DBService {
  static final DBService _instance = DBService._internal();
  factory DBService() => _instance;
  DBService._internal();

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'healthmate.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE health_records (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          date TEXT NOT NULL,
          steps INTEGER NOT NULL,
          calories INTEGER NOT NULL,
          water INTEGER NOT NULL
        )
      ''');
      
      final today = DateTime.now();
      final sampleData = [
        {'steps': 12000, 'calories': 450, 'water': 2500},
        {'steps': 8500, 'calories': 320, 'water': 2000},
        {'steps': 5000, 'calories': 180, 'water': 1500},
        {'steps': 15000, 'calories': 550, 'water': 3000},
        {'steps': 3000, 'calories': 120, 'water': 1200},
        {'steps': 9000, 'calories': 350, 'water': 2200},
        {'steps': 11000, 'calories': 420, 'water': 2400},
        {'steps': 6000, 'calories': 220, 'water': 1800},
        {'steps': 8000, 'calories': 300, 'water': 2000},
        {'steps': 13500, 'calories': 480, 'water': 2800},
        {'steps': 4000, 'calories': 150, 'water': 1400},
        {'steps': 7500, 'calories': 280, 'water': 1900},
        {'steps': 10000, 'calories': 380, 'water': 2300},
        {'steps': 14000, 'calories': 520, 'water': 2900},
        {'steps': 5500, 'calories': 200, 'water': 1600},
        {'steps': 8800, 'calories': 330, 'water': 2100},
        {'steps': 11500, 'calories': 440, 'water': 2600},
        {'steps': 3500, 'calories': 130, 'water': 1300},
        {'steps': 7800, 'calories': 290, 'water': 1950},
        {'steps': 16000, 'calories': 580, 'water': 3200},
        {'steps': 6200, 'calories': 230, 'water': 1750},
        {'steps': 10500, 'calories': 400, 'water': 2400},
        {'steps': 8200, 'calories': 310, 'water': 2050},
        {'steps': 4500, 'calories': 160, 'water': 1450},
        {'steps': 13000, 'calories': 470, 'water': 2700},
        {'steps': 9200, 'calories': 360, 'water': 2250},
        {'steps': 5800, 'calories': 210, 'water': 1650},
        {'steps': 11200, 'calories': 430, 'water': 2550},
        {'steps': 7200, 'calories': 270, 'water': 1850},
        {'steps': 14500, 'calories': 530, 'water': 3000},
      ];

      for (int i = 0; i < sampleData.length; i++) {
        final date = today.subtract(Duration(days: i));
        await db.insert('health_records', {
          'date': date.toIso8601String().substring(0, 10),
          'steps': sampleData[i]['steps'],
          'calories': sampleData[i]['calories'],
          'water': sampleData[i]['water'],
        });
      }
    });
  }

  Future<int> insertRecord(HealthRecord record) async {
    final database = await db;
    return await database.insert('health_records', record.toMap());
  }

  Future<List<HealthRecord>> fetchAll() async {
    final database = await db;
    final res = await database.query('health_records', orderBy: 'date DESC');
    return res.map((e) => HealthRecord.fromMap(e)).toList();
  }

  Future<List<HealthRecord>> fetchByDate(String date) async {
    final database = await db;
    final res = await database.query('health_records', where: 'date = ?', whereArgs: [date]);
    return res.map((e) => HealthRecord.fromMap(e)).toList();
  }

  Future<int> updateRecord(HealthRecord record) async {
    final database = await db;
    return await database.update('health_records', record.toMap(), where: 'id = ?', whereArgs: [record.id]);
  }

  Future<int> deleteRecord(int id) async {
    final database = await db;
    return await database.delete('health_records', where: 'id = ?', whereArgs: [id]);
  }
}