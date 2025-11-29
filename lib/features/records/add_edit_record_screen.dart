import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../features/health_tracking/health_record.dart';
import '../../features/health_tracking/health_provider.dart';

class AddEditRecordScreen extends StatefulWidget {
  const AddEditRecordScreen({super.key});
  @override
  State<AddEditRecordScreen> createState() => _AddEditRecordScreenState();
}

class _AddEditRecordScreenState extends State<AddEditRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dateCtl = TextEditingController();
  final _stepsCtl = TextEditingController();
  final _calCtl = TextEditingController();
  final _waterCtl = TextEditingController();
  HealthRecord? editing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)!.settings.arguments;
    if (arg is HealthRecord) {
      editing = arg;
      _dateCtl.text = editing!.date;
      _stepsCtl.text = editing!.steps.toString();
      _calCtl.text = editing!.calories.toString();
      _waterCtl.text = editing!.water.toString();
    } else if (_dateCtl.text.isEmpty) {
      _dateCtl.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HealthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text(editing == null ? 'Add Record' : 'Edit Record'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Header text
              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text(
                  'Track Your Daily Health',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              TextFormField(
                controller: _dateCtl,
                decoration: const InputDecoration(
                  labelText: 'Date',
                  hintText: 'yyyy-MM-dd',
                  prefixIcon: Icon(Icons.calendar_today, color: Colors.teal),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (v) => v!.isEmpty ? 'Please enter date' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stepsCtl,
                decoration: const InputDecoration(
                  labelText: 'Steps',
                  hintText: 'Enter number of steps',
                  prefixIcon: Icon(Icons.directions_walk, color: Colors.teal),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Please enter steps' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _calCtl,
                decoration: const InputDecoration(
                  labelText: 'Calories',
                  hintText: 'Enter calories burned',
                  prefixIcon: Icon(Icons.local_fire_department, color: Colors.teal),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Please enter calories' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _waterCtl,
                decoration: const InputDecoration(
                  labelText: 'Water (ml)',
                  hintText: 'Enter water intake in ml',
                  prefixIcon: Icon(Icons.water_drop, color: Colors.teal),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Please enter water amount' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  final r = HealthRecord(
                    id: editing?.id,
                    date: _dateCtl.text.trim(),
                    steps: int.parse(_stepsCtl.text),
                    calories: int.parse(_calCtl.text),
                    water: int.parse(_waterCtl.text),
                  );
                  if (editing == null) {
                    await provider.addRecord(r);
                  } else {
                    await provider.updateRecord(r);
                  }
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  editing == null ? 'Add Record' : 'Update Record',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}