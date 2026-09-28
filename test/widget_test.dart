import 'package:flutter_test/flutter_test.dart';
import 'package:newapp/main.dart';

void main() {
  testWidgets('DemoClass displays welcome text', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that 'Welcome to demo class' text is displayed.
    expect(find.text('Welcome to demo class'), findsOneWidget);
  });
}
