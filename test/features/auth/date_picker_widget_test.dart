import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdating/features/auth/widgets/date_picker_widget.dart';

void main() {
  testWidgets('Date picker opens and returns the selected date', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    DateTime? selectedDate;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                selectedDate = await DatePickerWidget.show(
                  context: context,
                  initialDate: DateTime(2025, 5, 14),
                  title: 'Select Birthday',
                  confirmText: 'Confirm',
                );
              },
              child: const Text('Select age'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Select age'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Select Birthday'), findsOneWidget);

    await tester.tap(find.text('15'));
    await tester.pump();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    expect(find.text('Select Birthday'), findsNothing);
    expect(selectedDate, DateTime(2025, 5, 15));
  });
}
