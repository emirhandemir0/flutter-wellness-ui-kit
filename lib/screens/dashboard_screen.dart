import 'package:flutter/material.dart';
import '../models/wellness_models.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.sessions,
    required this.romEntries,
  });

  final List<ExerciseSession> sessions;
  final List<RomEntry> romEntries;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _selectedCategory = 'Tümü';

  static const _categories = ['Tümü', 'Mobilite', 'Esneme', 'Denge'];

  @override
  Widget build(BuildContext context) {
    final avgScore = RomProgressCalculator.averageFormScore(widget.sessions);
    final completion = RomProgressCalculator.weeklyCompletionRate(widget.sessions);
    final romDelta = RomProgressCalculator.improvementDelta(widget.romEntries);
    final statusLabel = RomProgressCalculator.summaryLabel(widget.sessions);

    final filtered = _selectedCategory == 'Tümü'
        ? widget.sessions
        : widget.sessions.where((s) => s.category == _selectedCategory).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFEBF5FB),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Günlük Hareket & Sağlık Özeti',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1A5276),
                          ),
                    ),
                    Text(
                      statusLabel,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A5276),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _MetricBox(
                      label: 'Form Puanı',
                      value: '${avgScore.toStringAsFixed(0)}/100',
                    ),
                    const SizedBox(width: 8),
                    _MetricBox(
                      label: 'Tamamlama',
                      value: '%${completion.toStringAsFixed(0)}',
                    ),
                    const SizedBox(width: 8),
                    _MetricBox(
                      label: 'ROM Gelişimi',
                      value: '${romDelta >= 0 ? '+' : ''}${romDelta.toStringAsFixed(0)}°',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Planlı Seanslar',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final cat in _categories)
              ChoiceChip(
                label: Text(cat),
                selected: _selectedCategory == cat,
                onSelected: (_) => setState(() => _selectedCategory = cat),
              ),
          ],
        ),
        const SizedBox(height: 8),
        for (final session in filtered)
          Card(
            child: ListTile(
              leading: Icon(
                session.completed ? Icons.check_circle : Icons.radio_button_unchecked,
                color: session.completed ? const Color(0xFF1A5276) : Colors.grey,
              ),
              title: Text(session.title),
              subtitle: Text('${session.category} · ${session.repetitions} tekrar'),
              trailing: Chip(
                label: Text('${session.formScore.toStringAsFixed(0)} puan'),
              ),
            ),
          ),
      ],
    );
  }
}

class _MetricBox extends StatelessWidget {
  const _MetricBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A5276),
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
