import 'package:loovi_tokens/loovi_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Seed `DividerVertical.variant` (`full-width | inset | middle-inset`).
/// There is no with-subhead variant (seed `rules.noSubhead`).
enum LooviDividerVerticalVariant { fullWidth, inset, middleInset }

/// DividerVertical (Figma 3653:22924) — non-interactive vertical separator
/// between adjacent content, columns, actions or grouped controls. Never
/// focusable, never tappable; not a layout container.
///
/// Paint (mode app-cliente):
/// - dividerLine: `border/width/012` (1) wide, `color/border/2`, fills the
///   available height (give it a bounded height, e.g. inside an
///   [IntrinsicHeight] row or a [SizedBox]).
/// - full-width: edge to edge.
/// - inset: `spacing/200` at the top (start) only.
/// - middle-inset: `spacing/200` at top and bottom.
///
/// Accessibility (seed): decorative by default (hidden). Set [decorative] =
/// false when it separates meaningful regions.
class LooviDividerVertical extends StatelessWidget {
  const LooviDividerVertical({
    super.key,
    this.variant = LooviDividerVerticalVariant.fullWidth,
    this.decorative = true,
  });

  final LooviDividerVerticalVariant variant;

  /// Hide from assistive technologies (React default true).
  final bool decorative;

  @override
  Widget build(BuildContext context) {
    final t = LooviTokens.of(context);
    final line = SizedBox(
      width: t.borderWidth.s012,
      height: double.infinity,
      child: ColoredBox(color: t.color.border2),
    );
    final inset = t.spacing.s200;
    final Widget divider = switch (variant) {
      LooviDividerVerticalVariant.fullWidth => line,
      LooviDividerVerticalVariant.inset => Padding(padding: EdgeInsets.only(top: inset), child: line),
      LooviDividerVerticalVariant.middleInset => Padding(padding: EdgeInsets.symmetric(vertical: inset), child: line),
    };
    if (decorative) return ExcludeSemantics(child: divider);
    // Flutter has no separator role: announce it as "Separador".
    return Semantics(container: true, label: 'Separador', child: ExcludeSemantics(child: divider));
  }
}
