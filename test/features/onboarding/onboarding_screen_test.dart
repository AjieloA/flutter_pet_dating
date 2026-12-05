import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdating/features/onboarding/onboarding_screen.dart';
import 'package:petdating/features/onboarding/widgets/onboarding_widget.dart';

void main() {
  for (final scenario in [
    (name: 'small screen', size: const Size(320, 568), textScale: 1.0),
    (name: 'large text', size: const Size(320, 568), textScale: 2.0),
    (name: 'landscape', size: const Size(568, 320), textScale: 1.0),
    (name: 'tablet', size: const Size(1024, 768), textScale: 1.0),
  ]) {
    testWidgets('${scenario.name}: content fits and Next stays reachable', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = scenario.size;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(scenario.textScale),
              padding: const EdgeInsets.only(top: 24, bottom: 16),
            ),
            child: child!,
          ),
          home: const OnboardingScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final pageView = find.byType(PageView);
      final visiblePages = find.descendant(
        of: pageView,
        matching: find.byType(OnboardingWidget),
      );
      expect(find.text('Welcome to Luppy').hitTestable(), findsOneWidget);
      expect(tester.getTopLeft(find.text('Skip')).dy, greaterThanOrEqualTo(24));
      expect(
        tester.getSize(pageView).height,
        tester.getSize(visiblePages).height,
      );

      for (final title in ["Create your dog's profile.", 'Start swiping!']) {
        await tester.drag(pageView, Offset(-scenario.size.width * 0.8, 0));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text(title).hitTestable(), findsOneWidget);
        expect(
          tester.getSize(pageView).height,
          tester.getSize(visiblePages).height,
        );
      }

      final button = find.byWidgetPredicate(
        (widget) => widget is Semantics && widget.properties.label == 'Next',
      );
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      expect(button.hitTestable(), findsOneWidget);
      expect(
        tester.getBottomRight(button).dy,
        lessThanOrEqualTo(scenario.size.height - 16),
      );
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
