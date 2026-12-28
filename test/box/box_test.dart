import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableBoxX', () {
    group('ergoBox', () {
      testWidgets('returns the receiver unchanged when no parameters are set',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(),
          ),
        );

        // No wrapper was added.
        expect(find.byType(DecoratedBox), findsNothing);
        expect(find.byType(Padding), findsNothing);
        expect(find.byType(ClipRRect), findsNothing);
        expect(find.text('Hi'), findsOneWidget);
      });

      testWidgets('wraps in DecoratedBox with color', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(color: const Color(0xFF2196F3)),
          ),
        );

        final decorated =
            tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        final decoration = decorated.decoration as BoxDecoration;
        expect(decoration.color, const Color(0xFF2196F3));
      });

      testWidgets('wraps in DecoratedBox with gradient', (tester) async {
        const gradient = LinearGradient(
          colors: [Color(0xFF2196F3), Color(0xFF4CAF50)],
        );
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(gradient: gradient),
          ),
        );

        final decorated =
            tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        final decoration = decorated.decoration as BoxDecoration;
        expect(decoration.gradient, gradient);
      });

      testWidgets('wraps in DecoratedBox with radius → BorderRadius.circular',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(radius: 12),
          ),
        );

        final decorated =
            tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        final decoration = decorated.decoration as BoxDecoration;
        expect(decoration.borderRadius, BorderRadius.circular(12));
      });

      testWidgets('wraps in DecoratedBox with custom borderRadius',
          (tester) async {
        const radius = BorderRadius.only(
          topLeft: Radius.circular(8),
          bottomRight: Radius.circular(16),
        );
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(borderRadius: radius),
          ),
        );

        final decorated =
            tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        final decoration = decorated.decoration as BoxDecoration;
        expect(decoration.borderRadius, radius);
      });

      testWidgets('wraps in DecoratedBox with border', (tester) async {
        final border = Border.all(color: const Color(0xFF000000), width: 1);
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(border: border),
          ),
        );

        final decorated =
            tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        final decoration = decorated.decoration as BoxDecoration;
        expect(decoration.border, border);
      });

      testWidgets('wraps in DecoratedBox with boxShadow', (tester) async {
        const shadow = BoxShadow(
          color: Color(0x33000000),
          blurRadius: 8,
          offset: Offset(0, 4),
        );
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(boxShadow: const [shadow]),
          ),
        );

        final decorated =
            tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        final decoration = decorated.decoration as BoxDecoration;
        expect(decoration.boxShadow, const [shadow]);
      });

      testWidgets('wraps in Padding when padding is set', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(padding: const EdgeInsets.all(16)),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(padding.padding, const EdgeInsets.all(16));
      });

      testWidgets('wraps in ClipRRect when clip is true and radius is set',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(radius: 12, clip: true),
          ),
        );

        final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
        expect(clip.borderRadius, BorderRadius.circular(12));
      });

      testWidgets('does not wrap in ClipRRect when clip is true but no radius',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi')
                .ergoBox(color: const Color(0xFF2196F3), clip: true),
          ),
        );

        // No radius → no ClipRRect.
        expect(find.byType(ClipRRect), findsNothing);
      });

      testWidgets('wraps with padding + decoration + clip (full chain)',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFF2196F3),
              radius: 12,
              clip: true,
            ),
          ),
        );

        // All three wrappers are present.
        expect(find.byType(ClipRRect), findsOneWidget);
        expect(find.byType(Padding), findsOneWidget);
        expect(find.byType(DecoratedBox), findsOneWidget);

        // Order: ClipRRect → Padding → DecoratedBox → Text
        final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
        expect(clip.child, isA<Padding>());
        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(padding.child, isA<DecoratedBox>());
        final decorated =
            tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        expect(decorated.child, isA<Text>());
      });

      testWidgets('preserves the receiver as child', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoBox(color: const Color(0xFF2196F3)),
          ),
        );

        final decorated =
            tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        expect(decorated.child, isA<Text>());
      });
    });

    group('chaining', () {
      testWidgets('chains ergoBox + ergoTap + ergoOpacity outside-in',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi')
                .ergoBox(
                  padding: const EdgeInsets.all(16),
                  color: const Color(0xFF2196F3),
                  radius: 12,
                )
                .ergoTap(() {})
                .ergoOpacity(0.9),
          ),
        );

        expect(find.byType(Opacity), findsOneWidget);
        expect(find.byType(GestureDetector), findsOneWidget);
        expect(find.byType(ClipRRect), findsNothing); // clip was false
        expect(find.byType(Padding), findsOneWidget);
        expect(find.byType(DecoratedBox), findsOneWidget);
      });
    });
  });
}
