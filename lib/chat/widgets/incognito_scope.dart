import 'package:claude_incognito_mode/chat/widgets/incognito_ghost.dart';
import 'package:claude_incognito_mode/chat/widgets/incognito_ghost_flight.dart';
import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Holds the incognito mode for the widgets below it.
///
/// It also flies the ghost from [IncognitoGhostOrigin] to
/// [IncognitoGhostDestination] when the mode is turned on, and back when it is
/// turned off. The flying ghost is painted over the [child], so the scope has
/// to be above everything on its way.
class IncognitoScope extends StatefulWidget {
  const new({
    required this.child,
    super.key,
  });

  final Widget child;

  /// The state of the closest [IncognitoScope], for switching the mode.
  ///
  /// Doesn't make the [context] depend on the scope, so it isn't rebuilt when
  /// the mode changes. Use [isIncognitoOf] to read the mode.
  static IncognitoScopeState of(BuildContext context) {
    final scope = context
        .getInheritedWidgetOfExactType<_InheritedIncognitoScope>();

    assert(scope != null, 'No IncognitoScope found in the context.');

    return scope!.state;
  }

  /// Whether the incognito mode is on in the closest [IncognitoScope].
  ///
  /// The [context] is rebuilt when the mode changes.
  static bool isIncognitoOf(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_InheritedIncognitoScope>();

    assert(scope != null, 'No IncognitoScope found in the context.');

    return scope!.isIncognito;
  }

  @override
  State<IncognitoScope> createState() => IncognitoScopeState();
}

class IncognitoScopeState extends State<IncognitoScope>
    with SingleTickerProviderStateMixin {
  final GlobalKey _ghostOriginKey = GlobalKey();
  final GlobalKey _ghostDestinationKey = GlobalKey();

  /// Tells the boxes and the flight which of them paints the ghost.
  final ValueNotifier<_GhostPlace> _ghostPlace = ValueNotifier(
    _GhostPlace.origin,
  );

  late final _ghostFlight = AnimationController.unbounded(vsync: this);

  var _isIncognito = false;

  @override
  void dispose() {
    _ghostFlight.dispose();
    _ghostPlace.dispose();
    super.dispose();
  }

  /// Switches the mode and starts the flight. A ghost that is still in the air
  /// turns back.
  void toggle() {
    final isIncognito = !_isIncognito;

    setState(() {
      _isIncognito = isIncognito;
    });

    _ghostPlace.value = _GhostPlace.flight;

    // The future of an interrupted flight never completes, so only the last
    // flight hands the ghost over to a box.
    _ghostFlight
        .animateWith(
          IncognitoGhostFlight.simulation(
            progress: _ghostFlight.value,
            velocity: _ghostFlight.velocity,
            toDestination: isIncognito,
          ),
        )
        .then((_) {
          _ghostPlace.value = isIncognito
              ? _GhostPlace.destination
              : _GhostPlace.origin;
        });
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return _InheritedIncognitoScope(
      state: this,
      isIncognito: _isIncognito,
      child: Stack(
        children: [
          widget.child,
          Positioned.fill(
            child: IgnorePointer(
              child: IncognitoGhostFlight(
                flight: _ghostFlight,
                originKey: _ghostOriginKey,
                destinationKey: _ghostDestinationKey,
                originColor: _GhostPlace.origin.colorIn(colors),
                destinationColor: _GhostPlace.destination.colorIn(colors),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InheritedIncognitoScope extends InheritedWidget {
  const new({
    required this.state,
    required this.isIncognito,
    required super.child,
  });

  final IncognitoScopeState state;

  final bool isIncognito;

  @override
  bool updateShouldNotify(_InheritedIncognitoScope oldWidget) {
    return oldWidget.isIncognito != isIncognito;
  }
}

/// Who paints the ghost: one of the two boxes, or the flight layer.
enum _GhostPlace {
  origin,
  flight,
  destination;

  /// The ghost is an outline at the origin, and solid at the destination.
  double get fill => this == destination ? 1 : 0;

  Color colorIn(AppColors colors) {
    return this == destination ? colors.ghost : colors.icon;
  }
}

/// The box the ghost rests in while the incognito mode is off.
///
/// Put exactly one below an [IncognitoScope] and keep it in the tree.
class IncognitoGhostOrigin extends StatelessWidget {
  const new({
    required this.size,
    super.key,
  });

  /// The side of the box, and the size of the ghost in it.
  final double size;

  @override
  Widget build(BuildContext context) {
    return _GhostBox(
      place: _GhostPlace.origin,
      size: size,
    );
  }
}

/// The box the ghost rests in while the incognito mode is on.
///
/// Put exactly one below an [IncognitoScope] and keep it in the tree.
class IncognitoGhostDestination extends StatelessWidget {
  const new({
    required this.size,
    super.key,
  });

  /// The side of the box, and the size of the ghost in it.
  final double size;

  @override
  Widget build(BuildContext context) {
    return _GhostBox(
      place: _GhostPlace.destination,
      size: size,
    );
  }
}

/// Paints the resting ghost itself, so the ghost moves, scales and clips with
/// whatever the box is in, like a pressed button.
class _GhostBox extends StatelessWidget {
  const new({
    required this.place,
    required this.size,
  });

  final _GhostPlace place;

  final double size;

  @override
  Widget build(BuildContext context) {
    final scope = IncognitoScope.of(context);
    final colors = AppColors.of(context);

    return CustomPaint(
      key: place == _GhostPlace.origin
          ? scope._ghostOriginKey
          : scope._ghostDestinationKey,
      size: Size.square(size),
      painter: _RestingGhostPainter(
        place: place,
        ghostPlace: scope._ghostPlace,
        color: place.colorIn(colors),
      ),
    );
  }
}

class _RestingGhostPainter extends CustomPainter {
  new({
    required this.place,
    required this.ghostPlace,
    required this.color,
  }) : super(repaint: ghostPlace);

  final _GhostPlace place;

  final ValueListenable<_GhostPlace> ghostPlace;

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (ghostPlace.value != place) {
      return;
    }

    canvas
      ..save()
      ..scale(size.shortestSide / IncognitoGhost.extent);

    IncognitoGhost.paint(canvas, color: color, fill: place.fill);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_RestingGhostPainter oldDelegate) {
    return oldDelegate.place != place ||
        oldDelegate.ghostPlace != ghostPlace ||
        oldDelegate.color != color;
  }
}
