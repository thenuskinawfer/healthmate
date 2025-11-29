import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../features/health_tracking/health_provider.dart';
import 'widgets/record_tile.dart';

class RecordsListScreen extends StatefulWidget {
  const RecordsListScreen({super.key});
  @override
  State<RecordsListScreen> createState() => _RecordsListScreenState();
}
class _RecordsListScreenState extends State<RecordsListScreen> {
  final TextEditingController _dateController = TextEditingController();
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<HealthProvider>(context, listen: false).loadAll());
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HealthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Records'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.teal.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Search Records',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _dateController,
                        decoration: const InputDecoration(
                          hintText: 'Enter date (yyyy-MM-dd)',
                          prefixIcon: Icon(Icons.calendar_today, color: Colors.teal),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.search, color: Colors.teal, size: 28),
                      tooltip: 'Search',
                      onPressed: () {
                        final date = _dateController.text.trim();
                        if (date.isEmpty) {
                          provider.loadAll();
                        } else {
                          provider.searchByDate(date);
                        }
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.today, color: Colors.teal, size: 28),
                      tooltip: 'Today',
                      onPressed: () {
                        final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
                        _dateController.text = today;
                        provider.searchByDate(today);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator(color: Colors.teal))
                : provider.records.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.inbox,
                              size: 64,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No records found',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap + to add a new record',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: provider.records.length,
                        itemBuilder: (ctx, i) => RecordTile(record: provider.records[i]),
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}