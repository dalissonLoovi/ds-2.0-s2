import 'package:loovi_ds/loovi_ds.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump.dart';

const _t = LooviTokens.appCliente;

/// Story "Variants": full-width · inset · middle-inset, side by side.
class DividerVerticalVariants extends StatelessWidget {
  const DividerVerticalVariants({super.key});

  @override
  Widget build(BuildContext context) {
    final t = LooviTokens.of(context);
    return ColoredBox(
      color: t.color.backgroundSurface0,
      child: SizedBox(
        height: 120,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final v in LooviDividerVerticalVariant.values) LooviDividerVertical(variant: v),
          ],
        ),
      ),
    );
  }
}

Rect _line(WidgetTester tester, Key key) => tester.getRect(
      find.descendant(of: find.byKey(key), matching: find.byType(ColoredBox)).first,
    );

void main() {
  setUpAll(loadGoldenFonts);

  testWidgets('line: border/width/012 in color/border/2', (tester) async {
    await pumpLoovi(tester, const SizedBox(height: 120, child: Row(children: [LooviDividerVertical()])));
    final box = tester.widget<ColoredBox>(find.descendant(of: find.byType(LooviDividerVertical), matching: find.byType(ColoredBox)));
    expect(box.color, _t.color.border2);
    expect(tester.getSize(find.byType(LooviDividerVertical)).width, _t.borderWidth.s012);
  });

  testWidgets('insets: full-width 0 · inset top spacing/200 · middle-inset top and bottom', (tester) async {
    await pumpLoovi(
      tester,
      const SizedBox(
        height: 120,
        child: Row(children: [
          LooviDividerVertical(key: Key('f')),
          LooviDividerVertical(key: Key('i'), variant: LooviDividerVerticalVariant.inset),
          LooviDividerVertical(key: Key('m'), variant: LooviDividerVerticalVariant.middleInset),
        ]),
      ),
    );
    final top = tester.getRect(find.byKey(const Key('f'))).top;
    final f = _line(tester, const Key('f'));
    expect(f.top - top, 0);
    expect(f.height, 120);
    final i = _line(tester, const Key('i'));
    expect(i.top - top, _t.spacing.s200);
    expect(i.height, 120 - _t.spacing.s200);
    final m = _line(tester, const Key('m'));
    expect(m.top - top, _t.spacing.s200);
    expect(m.height, 120 - 2 * _t.spacing.s200);
  });

  testWidgets('semantics: decorative by default; separator opt-in', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpLoovi(
      tester,
      const SizedBox(
        height: 40,
        child: Row(children: [LooviDividerVertical(), LooviDividerVertical(decorative: false)]),
      ),
    );
    expect(find.bySemanticsLabel('Separador'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('non-interactive', (tester) async {
    await pumpLoovi(tester, const SizedBox(height: 40, child: Row(children: [LooviDividerVertical()])));
    expect(find.descendant(of: find.byType(LooviDividerVertical), matching: find.byType(GestureDetector)), findsNothing);
  });

  testWidgets('golden: variants', (tester) async {
    await pumpGolden(tester, const DividerVerticalVariants(), height: 120);
    await expectLater(find.byType(DividerVerticalVariants), matchesGoldenFile('../goldens/divider_vertical_variants.png'));
  });
}
