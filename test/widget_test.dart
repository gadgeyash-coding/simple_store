import 'package:flutter_test/flutter_test.dart';
import 'package:simple_e_commerce_store/main.dart';

void main() {
  testWidgets('App should load without crashing', (WidgetTester tester) async {
    // Basic test to ensure the app starts.
    // We use EcommerceApp() which is our main class.
    await tester.pumpWidget(const EcommerceApp());
    expect(find.byType(EcommerceApp), findsOneWidget);
  });
}
