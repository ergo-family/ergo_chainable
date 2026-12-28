import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableSafeAreaX', () {
    group('ergoSafeArea', () {
      testWidgets('wraps in SafeArea with all edges enabled by default',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoSafeArea(),
          ),
        );

        final safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
        expect(safeArea.top, isTrue);
        expect(safeArea.bottom, isTrue);
        expect(safeArea.left, isTrue);
        expect(safeArea.right, isTrue);
        expect(safeArea.child, isA<Text>());
      });

      testWidgets('allows opting out of each edge individually',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoSafeArea(
              top: false,
              bottom: false,
              left: false,
              right: false,
            ),
          ),
        );

        final safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
        expect(safeArea.top, isFalse);
        expect(safeArea.bottom, isFalse);
        expect(safeArea.left, isFalse);
        expect(safeArea.right, isFalse);
      });

      testWidgets('allows opting out of a single edge', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoSafeArea(bottom: false),
          ),
        );

        final safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
        expect(safeArea.top, isTrue);
        expect(safeArea.bottom, isFalse);
        expect(safeArea.left, isTrue);
        expect(safeArea.right, isTrue);
      });

      testWidgets('preserves the receiver as child', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoSafeArea(),
          ),
        );

        expect(find.byType(Text), findsOneWidget);
      });
    });

    group('chaining', () {
      testWidgets('chains pad + safeArea + background outside-in',
          (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi')
                .ergoPad(16)
                .ergoBackground(const Color(0xFFFFFFFF))
                .ergoSafeArea(),
          ),
        );

        expect(find.byType(SafeArea), findsOneWidget);
        expect(find.byType(ColoredBox), findsOneWidget);

        // SafeArea adds its own Padding internally. There are two Paddings:
        // 1. SafeArea's internal one (padding: EdgeInsets.zero in test env)
        // 2. Our explicit ergoPad(16) one
        // Assert at least one Padding has the ergoPad's 16 value.
        final paddings =
            tester.widgetList<Padding>(find.byType(Padding)).toList();
        expect(
            paddings.any((p) => p.padding == const EdgeInsets.all(16)), isTrue);

        // SafeArea was last → outermost
        final safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
        expect(safeArea.child, isA<ColoredBox>());
      });
    });
  });
}
