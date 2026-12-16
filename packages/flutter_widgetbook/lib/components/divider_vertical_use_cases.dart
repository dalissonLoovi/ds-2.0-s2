import 'package:loovi_ds/loovi_ds.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import 'seed_header.dart';

String _variantName(LooviDividerVerticalVariant v) => switch (v) {
  LooviDividerVerticalVariant.fullWidth => 'full-width',
  LooviDividerVerticalVariant.inset => 'inset',
  LooviDividerVerticalVariant.middleInset => 'middle-inset',
};

/// DividerVertical (seed node 3653:22924): Playground + Variants.
WidgetbookComponent looviDividerVerticalComponent() => WidgetbookComponent(
  name: 'DividerVertical',
  useCases: [
    WidgetbookUseCase(
      name: 'Playground',
      builder: (context) {
        final k = context.knobs;
        return SeedStory(
          component: 'DividerVertical',
          child: SizedBox(
            height: 120,
            child: LooviDividerVertical(
              variant: k.object.dropdown<LooviDividerVerticalVariant>(
                label: 'variant',
                options: LooviDividerVerticalVariant.values,
                labelBuilder: _variantName,
              ),
              decorative: k.boolean(label: 'decorative', initialValue: true),
            ),
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Variants',
      builder: (context) => SeedStory(
        component: 'DividerVertical',
        showDescription: false,
        child: SizedBox(
          height: 120,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [for (final v in LooviDividerVerticalVariant.values) LooviDividerVertical(variant: v)],
          ),
        ),
      ),
    ),
  ],
);
