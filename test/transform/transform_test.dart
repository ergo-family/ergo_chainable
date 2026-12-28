import 'dart:math' as math;

import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableTransformX', () {
    group('ergoRotate', () {
      testWidgets('wraps in Transform', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoRotate(0.5),
          ),
        );

        expect(find.byType(Transform), findsOneWidget);
      });

      testWidgets('applies the given angle', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoRotate(math.pi / 2),
          ),
        );

        final transform = tester.widget<Transform>(find.byType(Transform));
        // Rotate uses Matrix4.rotationZ. Check the (0,0) element ≈ cos(π/2) = 0.
        expect(transform.transform.entry(0, 0), closeTo(0.0, 1e-9));
      });

      testWidgets('accepts an alignment', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child:
                const Text('Hi').ergoRotate(0.5, alignment: Alignment.center),
          ),
        );

        final transform = tester.widget<Transform>(find.byType(Transform));
        expect(transform.alignment, Alignment.center);
      });

      testWidgets('accepts a null alignment (default)', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoRotate(0.5),
          ),
        );

        final transform = tester.widget<Transform>(find.byType(Transform));
        expect(transform.alignment, isNull);
      });

      testWidgets('preserves the receiver as child', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoRotate(0.5),
          ),
        );

        final transform = tester.widget<Transform>(find.byType(Transform));
        expect(transform.child, isA<Text>());
      });
    });

    group('chaining', () {
      testWidgets('chains pad + rotate + background outside-in',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi')
                .ergoPad(16)
                .ergoBackground(const Color(0xFF2196F3))
                .ergoRotate(0.5),
          ),
        );

        expect(find.byType(Transform), findsOneWidget);
        expect(find.byType(ColoredBox), findsOneWidget);
        expect(find.byType(Padding), findsOneWidget);

        // Transform was last → outermost
        final transform = tester.widget<Transform>(find.byType(Transform));
        expect(transform.child, isA<ColoredBox>());
      });
    });
  });
}
