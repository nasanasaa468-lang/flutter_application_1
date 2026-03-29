import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Uygulama baslatma testi', (WidgetTester tester) async {
    // Uygulamayı başlat
    await tester.pumpWidget(const UzayLimaniApp());

    // Giriş ekranındaki metnin varlığını kontrol et
    expect(find.text('TÜRKİYE\nUZAY LİMANI'), findsOneWidget);

    // Simülasyon butonu var mı kontrol et
    expect(find.text('SİMÜLASYONU BAŞLAT'), findsOneWidget);
  });
}
