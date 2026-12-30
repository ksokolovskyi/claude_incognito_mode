import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:claude_incognito_mode/widgets/widgets.dart';
import 'package:flutter/widgets.dart';

/// A static copy of the tab bar with the first tab selected. Nothing in it can
/// be tapped.
class BottomBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _Tab(asset: 'assets/images/chats.svg', isSelected: true),
        _Tab(asset: 'assets/images/projects.svg'),
        _Tab(asset: 'assets/images/code.svg'),
        _Tab(asset: 'assets/images/artifacts.svg'),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  const new({
    required this.asset,
    this.isSelected = false,
  });

  final String asset;

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return SizedBox(
      width: 75,
      height: 44,
      child: Center(
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: isSelected ? colors.tabSelected : null,
            shape: const StadiumBorder(),
          ),
          child: SizedBox(
            width: 64,
            height: 44,
            child: Center(
              child: AppIcon(
                asset: asset,
                color: isSelected ? colors.icon : colors.iconMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
