class ExerciseSession {
  const ExerciseSession({
    required this.title,
    required this.category,
    required this.repetitions,
    required this.formScore,
    required this.completed,
  });

  final String title;
  final String category;
  final int repetitions;
  final double formScore;
  final bool completed;
}

class RomEntry {
  const RomEntry({
    required this.jointName,
    required this.angleDegrees,
    required this.recordedAt,
  });

  final String jointName;
  final double angleDegrees;
  final DateTime recordedAt;
}

class RomProgressCalculator {
  const RomProgressCalculator._();

  static double improvementDelta(List<RomEntry> entries) {
    if (entries.length < 2) return 0.0;
    return entries.last.angleDegrees - entries.first.angleDegrees;
  }

  static double averageFormScore(List<ExerciseSession> sessions) {
    if (sessions.isEmpty) return 0.0;
    final total = sessions.fold<double>(0.0, (sum, s) => sum + s.formScore);
    return total / sessions.length;
  }

  static double weeklyCompletionRate(List<ExerciseSession> sessions) {
    if (sessions.isEmpty) return 0.0;
    final done = sessions.where((s) => s.completed).length;
    return (done / sessions.length) * 100.0;
  }

  static String summaryLabel(List<ExerciseSession> sessions) {
    final rate = weeklyCompletionRate(sessions);
    if (rate >= 80) return 'Harika İlerleme';
    if (rate >= 50) return 'İyi Gidişat';
    return 'Başlangıç Aşaması';
  }
}
