import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:claude_incognito_mode/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

/// A static copy of the message bar: the placeholder and the buttons are only
/// for show.
///
/// Has to be below a [LiquidGlassLayer].
class Composer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return LiquidGlass(
      shape: const LiquidRoundedSuperellipse(borderRadius: 28),
      appearance: LiquidGlassAppearance.ios27Regular(
        brightness: Theme.brightnessOf(context),
        tint: colors.composerTint,
      ),
      shadows: colors.glassShadows,
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              const _Button(asset: 'assets/images/plus.svg'),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Ask Claude',
                  style: AppTextStyles.placeholder.copyWith(
                    color: colors.textPlaceholder,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const _Button(asset: 'assets/images/microphone.svg'),
              const SizedBox(width: 8),
              const _Button(
                asset: 'assets/images/voice.svg',
                isProminent: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Button extends StatelessWidget {
  const new({
    required this.asset,
    this.isProminent = false,
  });

  final String asset;

  final bool isProminent;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return SizedBox.square(
      dimension: 36,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: isProminent ? colors.controlProminent : colors.control,
          shape: const CircleBorder(),
        ),
        child: Center(
          child: AppIcon(
            asset: asset,
            color: isProminent ? colors.iconOnProminent : colors.icon,
          ),
        ),
      ),
    );
  }
}
