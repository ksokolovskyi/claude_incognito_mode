import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:flutter/widgets.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

/// A round glass button. It grows and glows while pressed, and stretches when
/// dragged.
///
/// Has to be below a [LiquidGlassLayer].
class GlassButton extends StatelessWidget {
  const new({
    required this.onTap,
    required this.semanticLabel,
    required this.child,
    super.key,
  });

  final VoidCallback onTap;

  final String semanticLabel;

  /// Painted on top of the glass, and scaled and stretched with it.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        onTap: onTap,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: LiquidStretch(
            interactionScale: 1.3,
            child: LiquidGlass(
              shape: const LiquidOval(),
              shadows: colors.glassShadows,
              child: GlassGlowLayer(
                child: GlassGlow(
                  glowColor: colors.glassGlow,
                  glowRadius: 2,
                  child: SizedBox.square(
                    dimension: 44,
                    child: Center(child: child),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
