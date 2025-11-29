import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../features/health_tracking/health_record.dart';
import '../../../features/health_tracking/health_provider.dart';

class RecordTile extends StatelessWidget {
  final HealthRecord record;
  const RecordTile({super.key, required this.record});
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HealthProvider>(context, listen: false);
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      color: Colors.teal,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      record.date,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Colors.grey),
                  onSelected: (v) async {
                    if (v == 'edit') {
                      Navigator.pushNamed(context, '/add', arguments: record);
                    }
                    if (v == 'delete') {
                      await provider.deleteRecord(record.id!);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Record deleted successfully'),
                          backgroundColor: Colors.teal,
                        ),
                      );
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: Colors.teal, size: 20),
                          SizedBox(width: 8),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: Colors.red, size: 20),
                          SizedBox(width: 8),
                          Text('Delete'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.directions_walk, color: Colors.teal, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Steps: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${record.steps}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.local_fire_department, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Calories: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${record.calories}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.water_drop, color: Colors.blue, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Water: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${record.water} ml',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}