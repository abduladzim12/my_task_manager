import 'package:flutter_test/flutter_test.dart';

import 'package:my_task_manager/main.dart';

void main() {
  testWidgets('app shows login screen by default', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Login'), findsWidgets);
  });
}
