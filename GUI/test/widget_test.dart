import 'package:flutter_test/flutter_test.dart';
import 'package:scorpion_robot/main.dart';

void main() {
  testWidgets('dashboard shows its feature panels', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScorpionRobotApp());

    expect(find.text('SCORPION'), findsOneWidget);
    expect(find.text('HARİTA VE TRAJEKTÖR'), findsOneWidget);
    expect(find.text('YAPAY ZEKA VİZYON VE KAMERA'), findsOneWidget);
    expect(find.text('YÜZ VERİTABANI'), findsOneWidget);
    expect(find.text('DURUM VE TELEMETRİ'), findsOneWidget);
    expect(find.text('SES VE OLAY LOGLARI'), findsOneWidget);
    expect(find.text('ROBOT KONTROLLERİ'), findsOneWidget);
  });

  testWidgets('robot controls pause and resume the simulator', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScorpionRobotApp());

    await tester.ensureVisible(find.text('DURAKLAT'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('DURAKLAT'));
    await tester.pump();
    expect(find.text('DURAKLATILDI'), findsOneWidget);
    expect(find.text('DEVAM ET'), findsOneWidget);

    await tester.ensureVisible(find.text('DEVAM ET'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('DEVAM ET'));
    await tester.pump();
    expect(find.text('ÇEVRİMİÇİ'), findsOneWidget);
  });
}
