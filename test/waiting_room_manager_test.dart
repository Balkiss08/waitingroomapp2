import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waiting_room_app2/main.dart';

void main() {
  testWidgets('should add a new client to the list on button tap', (WidgetTester tester) async {
    await tester.pumpWidget(const WaitingRoomApp());

    await tester.enterText(find.byKey(const Key('clientNameField')), 'Alice');
    await tester.tap(find.byKey(const Key('addButton')));
    await tester.pump();

    expect(find.text('Alice'), findsOneWidget);
    expect(find.text('Clients in Queue: 1'), findsOneWidget);
  });

  testWidgets('should remove a client from the list when the delete button is tapped', (WidgetTester tester) async {
    await tester.pumpWidget(const WaitingRoomApp());

    await tester.enterText(find.byKey(const Key('clientNameField')), 'Bob');
    await tester.tap(find.byKey(const Key('addButton')));
    await tester.pump();

    await tester.tap(find.byKey(const Key('delete_Bob')));
    await tester.pump();

    expect(find.text('Bob'), findsNothing);
    expect(find.text('Clients in Queue: 0'), findsOneWidget);
  });
}
