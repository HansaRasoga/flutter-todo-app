import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/main.dart';

void main() {
  testWidgets('App starts with empty state', (tester) async {
    await tester.pumpWidget(const TodoApp());
    expect(find.text('My Tasks'), findsOneWidget);
  });
}