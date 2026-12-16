import 'package:example_cross_file_manager/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('The demo app builds and loads the assets file manager', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const App());
    expect(find.byType(MaterialApp), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('Priority File Detection'), findsOneWidget);
  });
}
