
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_navigator/main.dart';

void main() {
  testWidgets('Campus Navigator welcome screen loads',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CampusNavigatorApp());

    expect(find.text('CAMPUS NAVIGATOR'), findsOneWidget);
    expect(find.text('Student / Visitor'), findsOneWidget);
    expect(find.text('Administrator'), findsOneWidget);
  });
}
