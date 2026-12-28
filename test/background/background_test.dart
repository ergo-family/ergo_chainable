import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableBackgroundX', () {
    group('ergoBackground', () {
      testWidgets('wraps in ColoredBox with the given color', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBackground(const Color(0xFF2196F3)),
          ),
        );

        final box = tester.widget<ColoredBox>(find.byType(ColoredBox));
        expect(box.color, const Color(0xFF2196F3));
        expect(box.child, isA<Text>());
      });

      testWidgets('accepts a fully transparent color', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBackground(const Color(0x00000000)),
          ),
        );

        final box = tester.widget<ColoredBox>(find.byType(ColoredBox));
        expect(box.color, const Color(0x00000000));
      });

      testWidgets('preserves the receiver as child', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBackground(const Color(0xFFFFFFFF)),
          ),
        );

        expect(find.byType(Text), findsOneWidget);
      });
    });

    group('chaining', () {
      testWidgets('chains padding, background, clip outside-in',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi')
                .ergoPad(16)
                .ergoBackground(const Color(0xFF2196F3))
                .ergoClipRRect(12),
          ),
        );

        // All three wrappers are present
        expect(find.byType(ClipRRect), findsOneWidget);
        expect(find.byType(ColoredBox), findsOneWidget);
        expect(find.byType(Padding), findsOneWidget);

        // Outside-in: ClipRRect → ColoredBox → Padding → Text
        final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
        expect(clip.child, isA<ColoredBox>());
        final box = tester.widget<ColoredBox>(find.byType(ColoredBox));
        expect(box.child, isA<Padding>());
        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(padding.child, isA<Text>());
      });
    });
  });
}
