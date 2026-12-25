import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainablePaddingX', () {
    group('ergoPad', () {
      testWidgets('wraps in Padding with EdgeInsets.all', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPad(16),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(padding.padding, const EdgeInsets.all(16));
        expect(find.byType(Text), findsOneWidget);
      });

      testWidgets('handles zero padding', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPad(0),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(padding.padding, EdgeInsets.zero);
      });

      testWidgets('preserves the receiver as child', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPad(16),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(padding.child, isA<Text>());
      });
    });

    group('ergoPadOnly', () {
      testWidgets('defaults all sides to zero', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPadOnly(),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(padding.padding, EdgeInsets.zero);
      });

      testWidgets('sets only specified sides', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPadOnly(left: 16, top: 8),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(padding.padding, const EdgeInsets.only(left: 16, top: 8));
      });

      testWidgets('handles all four sides', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPadOnly(
              left: 1,
              top: 2,
              right: 3,
              bottom: 4,
            ),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(
          padding.padding,
          const EdgeInsets.only(left: 1, top: 2, right: 3, bottom: 4),
        );
      });
    });

    group('ergoPadEdge', () {
      testWidgets('accepts arbitrary EdgeInsets', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPadEdge(
              const EdgeInsets.fromLTRB(8, 16, 8, 16),
            ),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(
          padding.padding,
          const EdgeInsets.fromLTRB(8, 16, 8, 16),
        );
      });

      testWidgets('accepts EdgeInsetsDirectional', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPadEdge(
              const EdgeInsetsDirectional.only(start: 16),
            ),
          ),
        );

        final padding = tester.widget<Padding>(find.byType(Padding));
        expect(
          padding.padding,
          const EdgeInsetsDirectional.only(start: 16),
        );
      });
    });

    group('chaining (outside-in)', () {
      testWidgets('chains two paddings outside-in', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPad(8).ergoPad(16),
          ),
        );

        final paddings =
            tester.widgetList<Padding>(find.byType(Padding)).toList();
        expect(paddings.length, 2);
        // ergoPad(16) was last → outermost → paddings.first
        expect(paddings.first.padding, const EdgeInsets.all(16));
        // ergoPad(8) was first → innermost → paddings.last
        expect(paddings.last.padding, const EdgeInsets.all(8));
      });
    });
  });
}
