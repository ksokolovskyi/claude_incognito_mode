import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:claude_incognito_mode/widgets/widgets.dart';
import 'package:flutter/widgets.dart';

class Greeting extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(
          asset: 'assets/images/claude.svg',
          color: colors.logo,
          size: 38,
        ),
        const SizedBox(height: 17),
        Text(
          'Good afternoon, Kostia',
          style: AppTextStyles.greeting.copyWith(color: colors.textGreeting),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
