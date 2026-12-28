import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableVisibilityX', () {
    group('ergoOpacity', () {
      testWidgets('wraps in Opacity with the given value', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoOpacity(0.9),
          ),
        );

        final opacity = tester.widget<Opacity>(find.byType(Opacity));
        expect(opacity.opacity, 0.9);
        expect(opacity.child, isA<Text>());
      });

      testWidgets('accepts 0.0 (fully transparent)', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoOpacity(0.0),
          ),
        );

        final opacity = tester.widget<Opacity>(find.byType(Opacity));
        expect(opacity.opacity, 0.0);
      });

      testWidgets('accepts 1.0 (fully opaque)', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoOpacity(1.0),
          ),
        );

        final opacity = tester.widget<Opacity>(find.byType(Opacity));
        expect(opacity.opacity, 1.0);
      });

      testWidgets('preserves the receiver as child', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoOpacity(0.5),
          ),
        );

        expect(find.byType(Text), findsOneWidget);
      });
    });

    group('chaining', () {
      testWidgets('chains pad, background, opacity outside-in', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi')
                .ergoPad(16)
                .ergoBackground(const Color(0xFFFFFFFF))
                .ergoOpacity(0.9),
          ),
        );

        expect(find.byType(Opacity), findsOneWidget);
        expect(find.byType(ColoredBox), findsOneWidget);
        expect(find.byType(Padding), findsOneWidget);

        // Opacity was last → outermost
        final opacity = tester.widget<Opacity>(find.byType(Opacity));
        expect(opacity.child, isA<ColoredBox>());
      });
    });
  });
}
