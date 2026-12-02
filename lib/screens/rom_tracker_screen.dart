import 'package:flutter/material.dart';
import '../models/wellness_models.dart';

class RomTrackerScreen extends StatefulWidget {
  const RomTrackerScreen({
    super.key,
    required this.entries,
    required this.onAddEntry,
  });

  final List<RomEntry> entries;
  final ValueChanged<RomEntry> onAddEntry;

  @override
  State<RomTrackerScreen> createState() => _RomTrackerScreenState();
}

class _RomTrackerScreenState extends State<RomTrackerScreen> {
  String _selectedJoint = 'Diz Fleksiyonu';
  double _angle = 110;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Eklem Hareket Açıklığı (ROM) Kaydı',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1A5276),
                      ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _selectedJoint,
                  decoration: const InputDecoration(
                    labelText: 'Eklem / Hareket',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Diz Fleksiyonu', child: Text('Diz Fleksiyonu')),
                    DropdownMenuItem(value: 'Omuz Abdüksiyonu', child: Text('Omuz Abdüksiyonu')),
                    DropdownMenuItem(value: 'Kalça Fleksiyonu', child: Text('Kalça Fleksiyonu')),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _selectedJoint = value);
                  },
                ),
                const SizedBox(height: 12),
                Text('Ölçülen Açı: ${_angle.toStringAsFixed(0)}°'),
                Slider(
                  min: 20,
                  max: 160,
                  divisions: 28,
                  value: _angle,
                  label: '${_angle.toStringAsFixed(0)}°',
                  onChanged: (val) => setState(() => _angle = val),
                ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      widget.onAddEntry(
                        RomEntry(
                          jointName: _selectedJoint,
                          angleDegrees: _angle,
                          recordedAt: DateTime.now(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_chart),
                    label: const Text('Ölçümü Kaydet'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Ölçüm Geçmişi',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        for (final entry in widget.entries.reversed)
          Card(
            child: ListTile(
              leading: const Icon(Icons.straighten, color: Color(0xFF1A5276)),
              title: Text(entry.jointName),
              subtitle: Text(
                '${entry.recordedAt.year}-${entry.recordedAt.month.toString().padLeft(2, '0')}-${entry.recordedAt.day.toString().padLeft(2, '0')}',
              ),
              trailing: Text(
                '${entry.angleDegrees.toStringAsFixed(0)}°',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A5276),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
