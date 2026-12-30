import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:claude_incognito_mode/widgets/widgets.dart';
import 'package:flutter/widgets.dart';

/// Only there to complete the top bar: it reacts to a press, but opens nothing.
class MenuButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GlassButton(
      onTap: () {},
      semanticLabel: 'Menu',
      child: AppIcon(
        asset: 'assets/images/menu.svg',
        color: colors.icon,
      ),
    );
  }
}
