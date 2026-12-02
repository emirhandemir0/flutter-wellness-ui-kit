import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_wellness_ui_kit/main.dart';
import 'package:flutter_wellness_ui_kit/models/wellness_models.dart';

void main() {
  test('RomProgressCalculator computes delta, average score, and completion rate', () {
    final roms = [
      RomEntry(jointName: 'Diz', angleDegrees: 90, recordedAt: DateTime(2026, 11, 1)),
      RomEntry(jointName: 'Diz', angleDegrees: 115, recordedAt: DateTime(2026, 11, 15)),
    ];
    const sessions = [
      ExerciseSession(title: 'A', category: 'Mobilite', repetitions: 10, formScore: 90, completed: true),
      ExerciseSession(title: 'B', category: 'Denge', repetitions: 10, formScore: 80, completed: false),
    ];

    expect(RomProgressCalculator.improvementDelta(roms), 25.0);
    expect(RomProgressCalculator.averageFormScore(sessions), 85.0);
    expect(RomProgressCalculator.weeklyCompletionRate(sessions), 50.0);
    expect(RomProgressCalculator.summaryLabel(sessions), 'İyi Gidişat');
  });

  testWidgets('WellnessApp renders dashboard, filters sessions, and switches tabs', (tester) async {
    await tester.pumpWidget(const WellnessApp());

    expect(find.text('Günlük Hareket & Sağlık Özeti'), findsOneWidget);
    expect(find.text('+17°'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Esneme'));
    await tester.pumpAndSettle();
    expect(find.text('Masa Başı Boyun & Omuz Esneme'), findsOneWidget);
    expect(find.text('Tek Ayak Denge Pratiği'), findsNothing);

    await tester.tap(find.text('ROM Takip'));
    await tester.pumpAndSettle();
    expect(find.text('Eklem Hareket Açıklığı (ROM) Kaydı'), findsOneWidget);

    await tester.tap(find.text('Rehber'));
    await tester.pumpAndSettle();
    expect(find.text('Sağlıklı Yaşam Rehberliği Bildirimi'), findsOneWidget);
  });
}
