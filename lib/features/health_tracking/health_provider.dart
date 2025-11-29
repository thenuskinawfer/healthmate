import 'package:flutter/material.dart';
import 'health_record.dart';
import 'db_service.dart';

class HealthProvider extends ChangeNotifier {
  final DBService _db = DBService();
  List<HealthRecord> _records = [];
  List<HealthRecord> get records => _records;
  bool isLoading = false;

  Future<void> loadAll() async {
    isLoading = true;
    notifyListeners();
    _records = await _db.fetchAll();
    isLoading = false;
    notifyListeners();
  }

  Future<void> addRecord(HealthRecord r) async {
    await _db.insertRecord(r);
    await loadAll();
  }

  Future<void> updateRecord(HealthRecord r) async {
    if (r.id == null) return;
    await _db.updateRecord(r);
    await loadAll();
  }

  Future<void> deleteRecord(int id) async {
    await _db.deleteRecord(id);
    await loadAll();
  }

  Future<void> searchByDate(String date) async {
    isLoading = true;
    notifyListeners();
    _records = await _db.fetchByDate(date);
    isLoading = false;
    notifyListeners();
  }
}