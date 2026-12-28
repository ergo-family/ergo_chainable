import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoChainableAlignmentX', () {
    group('ergoCenter', () {
      testWidgets('wraps in Center', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoCenter(),
          ),
        );

        expect(find.byType(Center), findsOneWidget);
        expect(find.byType(Text), findsOneWidget);
      });

      testWidgets('preserves the receiver as child', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoCenter(),
          ),
        );

        final center = tester.widget<Center>(find.byType(Center));
        expect(center.child, isA<Text>());
      });
    });

    group('ergoAlign', () {
      testWidgets('wraps in Align with given alignment', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoAlign(Alignment.topLeft),
          ),
        );

        final align = tester.widget<Align>(find.byType(Align));
        expect(align.alignment, Alignment.topLeft);
        expect(align.child, isA<Text>());
      });

      testWidgets('accepts Alignment.center', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoAlign(Alignment.center),
          ),
        );

        final align = tester.widget<Align>(find.byType(Align));
        expect(align.alignment, Alignment.center);
      });

      testWidgets('accepts AlignmentDirectional', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoAlign(AlignmentDirectional.centerStart),
          ),
        );

        final align = tester.widget<Align>(find.byType(Align));
        expect(align.alignment, AlignmentDirectional.centerStart);
      });
    });

    group('chaining', () {
      testWidgets('chains alignment with padding outside-in', (tester) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: const Text('Hi').ergoPad(16).ergoCenter(),
          ),
        );

        expect(find.byType(Center), findsOneWidget);
        expect(find.byType(Padding), findsOneWidget);

        // Center was last → outermost
        final center = tester.widget<Center>(find.byType(Center));
        expect(center.child, isA<Padding>());
      });
    });
  });
}
