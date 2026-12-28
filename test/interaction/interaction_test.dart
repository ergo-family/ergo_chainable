import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableInteractionX', () {
    group('ergoTap (feedback: none)', () {
      testWidgets('wraps in GestureDetector', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoTap(() {}),
          ),
        );

        expect(find.byType(GestureDetector), findsOneWidget);
      });

      testWidgets('fires the onTap callback', (tester) async {
        var tapped = false;
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: const Text('Tap me').ergoTap(() => tapped = true),
            ),
          ),
        );

        await tester.tap(find.text('Tap me'));
        expect(tapped, isTrue);
      });

      testWidgets('accepts a null onTap', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoTap(null),
          ),
        );

        // Still wraps in GestureDetector, but tapping does nothing.
        expect(find.byType(GestureDetector), findsOneWidget);
        await tester.tap(find.text('Hi'));
        // No error thrown — GestureDetector handles null onTap gracefully.
      });

      testWidgets('uses HitTestBehavior.opaque', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoTap(() {}),
          ),
        );

        final gestureDetector =
            tester.widget<GestureDetector>(find.byType(GestureDetector));
        expect(gestureDetector.behavior, HitTestBehavior.opaque);
      });
    });

    group('ergoTap (feedback: scale)', () {
      testWidgets('wraps in GestureDetector + AnimatedScale', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoTap(
              () {},
              feedback: ErgoTapFeedback.scale,
            ),
          ),
        );

        expect(find.byType(GestureDetector), findsOneWidget);
        expect(find.byType(AnimatedScale), findsOneWidget);
      });

      testWidgets('scales down on tap down', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: const Text('Hi').ergoTap(
                () {},
                feedback: ErgoTapFeedback.scale,
              ),
            ),
          ),
        );

        final gesture =
            await tester.startGesture(tester.getCenter(find.text('Hi')));
        await tester.pump();

        final scale = tester.widget<AnimatedScale>(find.byType(AnimatedScale));
        expect(scale.scale, 0.96);

        await gesture.up();
        await tester.pump();
      });

      testWidgets('scales back on tap up', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: const Text('Hi').ergoTap(
                () {},
                feedback: ErgoTapFeedback.scale,
              ),
            ),
          ),
        );

        final gesture =
            await tester.startGesture(tester.getCenter(find.text('Hi')));
        await tester.pump();
        await gesture.up();
        await tester.pump();

        final scale = tester.widget<AnimatedScale>(find.byType(AnimatedScale));
        expect(scale.scale, 1.0);
      });
    });

    group('ergoTap (feedback: opacity)', () {
      testWidgets('wraps in GestureDetector + AnimatedOpacity', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoTap(
              () {},
              feedback: ErgoTapFeedback.opacity,
            ),
          ),
        );

        expect(find.byType(AnimatedOpacity), findsOneWidget);
      });

      testWidgets('dims on tap down', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: const Text('Hi').ergoTap(
                () {},
                feedback: ErgoTapFeedback.opacity,
              ),
            ),
          ),
        );

        final gesture =
            await tester.startGesture(tester.getCenter(find.text('Hi')));
        await tester.pump();

        final opacity =
            tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity));
        expect(opacity.opacity, 0.7);

        await gesture.up();
        await tester.pump();
      });
    });

    group('ergoTap (feedback: highlight)', () {
      testWidgets('wraps in GestureDetector + AnimatedContainer',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoTap(
              () {},
              feedback: ErgoTapFeedback.highlight,
              highlightColor: const Color(0xFFE3F2FD),
            ),
          ),
        );

        expect(find.byType(AnimatedContainer), findsOneWidget);
      });

      testWidgets('flashes highlight color on tap down', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: const Text('Hi').ergoTap(
                () {},
                feedback: ErgoTapFeedback.highlight,
                highlightColor: const Color(0xFFE3F2FD),
              ),
            ),
          ),
        );

        final gesture =
            await tester.startGesture(tester.getCenter(find.text('Hi')));
        await tester.pump();

        // AnimatedContainer stores color in `decoration` as a BoxDecoration.
        final container =
            tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
        final decoration = container.decoration as BoxDecoration?;
        expect(decoration?.color, const Color(0xFFE3F2FD));

        await gesture.up();
        await tester.pump();
      });

      testWidgets('clears highlight on tap up', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: const Text('Hi').ergoTap(
                () {},
                feedback: ErgoTapFeedback.highlight,
                highlightColor: const Color(0xFFE3F2FD),
              ),
            ),
          ),
        );

        final gesture =
            await tester.startGesture(tester.getCenter(find.text('Hi')));
        await tester.pump();
        await gesture.up();
        await tester.pump();
        await tester.pump(); // <-- extra pump to flush post-frame callback

        final container =
            tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
        final decoration = container.decoration as BoxDecoration?;
        expect(decoration?.color, isNull);
      });

      testWidgets('clears highlight on tap up', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: const Text('Hi').ergoTap(
                () {},
                feedback: ErgoTapFeedback.highlight,
                highlightColor: const Color(0xFFE3F2FD),
              ),
            ),
          ),
        );

        final gesture =
            await tester.startGesture(tester.getCenter(find.text('Hi')));
        await tester.pump();
        await gesture.up();
        await tester.pump();

        final container =
            tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
        final decoration = container.decoration as BoxDecoration?;
        // When _isPressed is false, color is null → BoxDecoration is created
        // with null color, so `decoration?.color` is null.
        expect(decoration?.color, isNull);
      });

      testWidgets('asserts in debug mode when highlightColor is null',
          (tester) async {
        // The assert only fires when feedback == highlight and highlightColor == null.
        // Since assertions are on in debug tests, this should throw.
        expect(
          () => const Text('Hi').ergoTap(
            () {},
            feedback: ErgoTapFeedback.highlight,
          ),
          throwsAssertionError,
        );
      });
    });

    group('ergoTap (feedback: scaleAndOpacity)', () {
      testWidgets('wraps in AnimatedScale + AnimatedOpacity', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoTap(
              () {},
              feedback: ErgoTapFeedback.scaleAndOpacity,
            ),
          ),
        );

        expect(find.byType(AnimatedScale), findsOneWidget);
        expect(find.byType(AnimatedOpacity), findsOneWidget);
      });
    });

    group('chaining', () {
      testWidgets('chains pad + tap', (tester) async {
        var tapped = false;
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: const Text('Hi').ergoPad(16).ergoTap(() => tapped = true),
            ),
          ),
        );

        await tester.tap(find.text('Hi'));
        expect(tapped, isTrue);
      });
    });
  });
}
