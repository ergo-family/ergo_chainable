import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableSizingX', () {
    group('ergoSized', () {
      testWidgets('wraps in SizedBox with width and height', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoSized(width: 200, height: 50),
          ),
        );

        final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
        expect(sizedBox.width, 200);
        expect(sizedBox.height, 50);
      });

      testWidgets('omits unspecified dimension', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoSized(width: 200),
          ),
        );

        final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
        expect(sizedBox.width, 200);
        expect(sizedBox.height, isNull);
      });

      testWidgets('preserves the receiver as child', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoSized(width: 200, height: 50),
          ),
        );

        final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
        expect(sizedBox.child, isA<Text>());
      });
    });

    group('ergoWidth', () {
      testWidgets('wraps in SizedBox with width only', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoWidth(200),
          ),
        );

        final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
        expect(sizedBox.width, 200);
        expect(sizedBox.height, isNull);
      });
    });

    group('ergoHeight', () {
      testWidgets('wraps in SizedBox with height only', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoHeight(50),
          ),
        );

        final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
        expect(sizedBox.height, 50);
        expect(sizedBox.width, isNull);
      });
    });

    group('ergoExpanded', () {
      testWidgets('wraps in Expanded with default flex 1', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                const Text('Hi').ergoExpanded(),
              ],
            ),
          ),
        );

        final expanded = tester.widget<Expanded>(find.byType(Expanded));
        expect(expanded.flex, 1);
      });

      testWidgets('respects custom flex', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                const Text('A').ergoExpanded(flex: 2),
                const Text('B').ergoExpanded(flex: 1),
              ],
            ),
          ),
        );

        final expandeds =
            tester.widgetList<Expanded>(find.byType(Expanded)).toList();
        expect(expandeds.length, 2);
        expect(expandeds[0].flex, 2);
        expect(expandeds[1].flex, 1);
      });
    });

    group('chaining', () {
      testWidgets('chains sizing and padding outside-in', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child:
                const Text('Hi').ergoPad(8).ergoSized(width: 200, height: 50),
          ),
        );

        expect(find.byType(SizedBox), findsOneWidget);
        expect(find.byType(Padding), findsOneWidget);

        final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
        expect(sizedBox.width, 200);
        // SizedBox is outermost → its child is the Padding
        expect(sizedBox.child, isA<Padding>());
      });
    });
  });
}
