import 'package:loovi_tokens/loovi_tokens.dart';
import 'package:material_ui/material_ui.dart';

import '../../foundation/loovi_icon.dart';
import '../../generated/loovi_icon_names.g.dart';
import '../button/loovi_button.dart';

/// Seed `Banner.status`.
enum LooviBannerStatus { success, warning, info, danger }

/// Seed `Banner.emphasis` (`meta.governance.feedbackColorRule`): `primary` =
/// saturated `background-feedback-primary/*`, `secondary` = soft
/// `background-feedback-secondary/*`. Default [primary] (Figma and React
/// default).
enum LooviBannerEmphasis { primary, secondary }

/// Banner (Figma 3098:2629) — inline contextual feedback at page, section,
/// card, form or flow level. Short, one-line message; optional secondary
/// action. Not a Toast, Modal, blocking dialog, promo hero, tag or CTA.
///
/// Paint (mode app-cliente):
/// - shell: fill `color/background-feedback-primary/{status}` (emphasis
///   primary) or `color/background-feedback-secondary/{status}` (secondary);
///   status=info uses the `system` feedback family on both emphases
///   (`background-feedback-primary|secondary/system`, Figma 2026-12-10). Radius
///   `border/radius/300`, padding-x `spacing/200`, gap messageContent →
///   action `spacing/100`.
/// - messageContent: min height `spacing/400`, padding-y `spacing/100` (the
///   root's), gap `spacing/100`; icon `component/banner/icon/size` (18) check-outline | alert-triangle-outline | info-circle-outline |
///   alert-circle-outline in `text/primary` (on a saturated feedback fill a
///   feedback/* icon would vanish — Figma binds text/primary).
/// - message: `body/small/regular` + `text/primary` on both emphases.
/// - action (seed `showAction`): [LooviButton] text / sm / primary (label
///   `text/primary`), standard sm geometry (40 paint, 48 dp target). A
///   Banner with action is 56 tall (seed `rules.action`); without, 48.
/// - layout (seed `rules.reflow`): the action stays on the message row at
///   its intrinsic width; the message wraps freely.
///
/// Accessibility (seed): the announcement is "{status word}. {message}";
/// live region (role=alert) only for warning | danger; the icon is
/// decorative; the action keeps its own button node.
class LooviBanner extends StatelessWidget {
  const LooviBanner({
    super.key,
    required this.message,
    this.status = LooviBannerStatus.info,
    this.emphasis = LooviBannerEmphasis.primary,
    this.showIcon = true,
    this.showAction = false,
    this.actionLabel,
    this.onAction,
    this.statusSemanticLabel,
    this.liveRegion,
  });

  /// Seed `message`.
  final String message;
  final LooviBannerStatus status;
  final LooviBannerEmphasis emphasis;

  /// Seed `showIcon`.
  final bool showIcon;

  /// Seed `showAction`. Renders only with an [actionLabel].
  final bool showAction;

  /// Seed `action` label (verb + complement, e.g. "Ver detalhes").
  final String? actionLabel;

  /// Action callback. Null = action disabled.
  final VoidCallback? onAction;

  /// Overrides the status word announced before the message.
  final String? statusSemanticLabel;

  /// Live region. Null = automatic: on for warning | danger.
  final bool? liveRegion;

  static String defaultStatusLabel(LooviBannerStatus s) => switch (s) {
        LooviBannerStatus.success => 'Sucesso',
        LooviBannerStatus.warning => 'Atenção',
        LooviBannerStatus.info => 'Informação',
        LooviBannerStatus.danger => 'Erro',
      };

  /// Status icon (seed `statusMap`).
  static String iconFor(LooviBannerStatus s) => switch (s) {
        LooviBannerStatus.success => LooviIcons.checkOutline,
        LooviBannerStatus.warning => LooviIcons.alertTriangleOutline,
        LooviBannerStatus.info => LooviIcons.infoCircleOutline,
        LooviBannerStatus.danger => LooviIcons.alertCircleOutline,
      };

  /// Shell fill for [status] × [emphasis].
  static Color fillFor(LooviTokens t, LooviBannerStatus s, LooviBannerEmphasis e) {
    final c = t.color;
    if (e == LooviBannerEmphasis.secondary) {
      return switch (s) {
        LooviBannerStatus.success => c.backgroundFeedbackSecondarySuccess,
        LooviBannerStatus.warning => c.backgroundFeedbackSecondaryWarning,
        LooviBannerStatus.info => c.backgroundFeedbackSecondarySystem,
        LooviBannerStatus.danger => c.backgroundFeedbackSecondaryDanger,
      };
    }
    return switch (s) {
      LooviBannerStatus.success => c.backgroundFeedbackPrimarySuccess,
      LooviBannerStatus.warning => c.backgroundFeedbackPrimaryWarning,
      LooviBannerStatus.info => c.backgroundFeedbackPrimarySystem,
      LooviBannerStatus.danger => c.backgroundFeedbackPrimaryDanger,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = LooviTokens.of(context);
    final hasAction = showAction && actionLabel != null;
    final urgent = liveRegion ?? (status == LooviBannerStatus.warning || status == LooviBannerStatus.danger);

    final messageContent = Padding(
      padding: EdgeInsets.symmetric(vertical: t.spacing.s100),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: t.spacing.s400),
        child: Row(
          children: [
            if (showIcon) ...[
              LooviIcon(iconFor(status), size: t.component.banner.iconSize, color: t.text.primary),
              SizedBox(width: t.spacing.s100),
            ],
            Expanded(
              child: ExcludeSemantics(
                child: Text(message, style: t.typography.bodySmallRegular.copyWith(color: t.text.primary)),
              ),
            ),
          ],
        ),
      ),
    );

    final shell = DecoratedBox(
      decoration: BoxDecoration(
        color: fillFor(t, status, emphasis),
        borderRadius: BorderRadius.circular(t.radius.s300),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: t.spacing.s200),
        // Seed rules.action: with an action the Banner is 56 tall
        // (spacing/100 + Button sm 40 + spacing/100); the 48 dp target of the
        // Button stays inside it, centered.
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: hasAction ? t.spacing.s700 : 0),
          child: Row(
            children: [
              Expanded(child: messageContent),
              if (hasAction) ...[
                SizedBox(width: t.spacing.s100),
                LooviButton(
                  label: actionLabel!,
                  onPressed: onAction,
                  variant: LooviButtonVariant.text,
                  size: LooviButtonSize.sm,
                ),
              ],
            ],
          ),
        ),
      ),
    );

    final statusWord = statusSemanticLabel ?? defaultStatusLabel(status);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      liveRegion: urgent,
      label: '$statusWord. $message',
      child: shell,
    );
  }
}
