import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableClippingX', () {
    group('ergoClipRRect', () {
      testWidgets('wraps in ClipRRect with circular radius', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoClipRRect(12),
          ),
        );

        final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
        expect(clip.borderRadius, BorderRadius.circular(12));
        expect(clip.child, isA<Text>());
      });

      testWidgets('handles zero radius', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoClipRRect(0),
          ),
        );

        final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
        expect(clip.borderRadius, BorderRadius.zero);
      });
    });

    group('ergoClipOval', () {
      testWidgets('wraps in ClipOval', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoClipOval(),
          ),
        );

        expect(find.byType(ClipOval), findsOneWidget);
        final clip = tester.widget<ClipOval>(find.byType(ClipOval));
        expect(clip.child, isA<Text>());
      });
    });

    group('chaining', () {
      testWidgets('chains clip with background outside-in', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi')
                .ergoBackground(const Color(0xFF0000FF))
                .ergoClipRRect(12),
          ),
        );

        expect(find.byType(ClipRRect), findsOneWidget);
        expect(find.byType(ColoredBox), findsOneWidget);

        // ClipRRect was last → outermost
        final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
        expect(clip.child, isA<ColoredBox>());
      });
    });
  });
}
