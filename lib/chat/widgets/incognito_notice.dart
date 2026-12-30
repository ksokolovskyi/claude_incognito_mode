import 'package:claude_incognito_mode/chat/widgets/incognito_scope.dart';
import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:flutter/widgets.dart';

class IncognitoNotice extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const IncognitoGhostDestination(size: 46),
        const SizedBox(height: 16),
        Text(
          'Incognito',
          style: AppTextStyles.title.copyWith(color: colors.textDefault),
        ),
        const SizedBox(height: 8),
        Text(
          'Incognito chats stay out of your\n'
          'history, memory, and search,\n'
          'and aren’t used to train Claude.',
          style: AppTextStyles.body.copyWith(color: colors.textDefault),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Text(
          'Learn more',
          style: AppTextStyles.link.copyWith(
            color: colors.textMuted,
            decoration: TextDecoration.underline,
            decorationColor: colors.textMuted,
          ),
        ),
      ],
    );
  }
}
