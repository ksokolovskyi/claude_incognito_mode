import 'package:claude_incognito_mode/chat/widgets/incognito_scope.dart';
import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:claude_incognito_mode/widgets/widgets.dart';
import 'package:flutter/widgets.dart';

/// Turns the incognito mode of the closest [IncognitoScope] on and off.
///
/// The ghost rests in it while the mode is off, and is replaced with the close
/// icon when the mode is on.
class IncognitoButton extends StatefulWidget {
  const new({super.key});

  @override
  State<IncognitoButton> createState() => _IncognitoButtonState();
}

class _IncognitoButtonState extends State<IncognitoButton>
    with SingleTickerProviderStateMixin {
  /// Late, because the scope can't be read before [didChangeDependencies].
  late bool _isIncognito = IncognitoScope.isIncognitoOf(context);

  /// The close icon shows up right after the ghost leaves. It disappears at
  /// once when the ghost starts to fly back, so it is never run in reverse.
  late final _closeController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 112),
    value: _isIncognito ? 1 : 0,
  );

  late final _closeOpacity = CurvedAnimation(
    parent: _closeController,
    curve: const Interval(30 / 112, 95 / 112),
  );

  /// The icon starts as a plus and turns an eighth of a circle into a cross.
  late final Animation<double> _closeTurns = _closeController.drive(
    Tween<double>(
      begin: 1 / 8,
      end: 0,
    ).chain(CurveTween(curve: const Interval(50 / 112, 1))),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final isIncognito = IncognitoScope.isIncognitoOf(context);

    if (isIncognito == _isIncognito) {
      return;
    }

    _isIncognito = isIncognito;

    if (isIncognito) {
      _closeController.forward();
    } else {
      _closeController.value = 0;
    }
  }

  @override
  void dispose() {
    _closeOpacity.dispose();
    _closeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GlassButton(
      onTap: IncognitoScope.of(context).toggle,
      semanticLabel: _isIncognito ? 'Leave incognito' : 'Go incognito',
      child: Stack(
        alignment: Alignment.center,
        children: [
          FadeTransition(
            opacity: _closeOpacity,
            child: RotationTransition(
              turns: _closeTurns,
              child: AppIcon(
                asset: 'assets/images/close.svg',
                color: colors.icon,
              ),
            ),
          ),
          const IncognitoGhostOrigin(size: 25.5),
        ],
      ),
    );
  }
}
