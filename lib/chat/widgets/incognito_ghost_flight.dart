import 'dart:math' as math;
import 'dart:ui';

import 'package:claude_incognito_mode/chat/widgets/incognito_ghost.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Paints the ghost while it flies between the boxes with [originKey] and
/// [destinationKey].
///
/// Paints nothing while the [flight] is at rest, because the box the ghost
/// rests in paints it then.
///
/// The boxes are looked up on every paint, so both have to stay in the tree.
/// Their sizes are the sizes of the ghost at the two ends of the flight.
///
/// `IncognitoScope` owns the boxes and runs the flight. This widget is not
/// meant to be used on its own.
class IncognitoGhostFlight extends LeafRenderObjectWidget {
  const new({
    required this.flight,
    required this.originKey,
    required this.destinationKey,
    required this.originColor,
    required this.destinationColor,
    super.key,
  });

  /// 0 at the origin and 1 at the destination. Unbounded, because the springs
  /// overshoot both ends.
  ///
  /// Run it with [simulation].
  final AnimationController flight;

  final GlobalKey originKey;

  final GlobalKey destinationKey;

  final Color originColor;

  final Color destinationColor;

  /// The ghost overshoots the destination a little and bounces back.
  static const _outwardSpring = SpringDescription(
    mass: 1,
    stiffness: 190,
    damping: 20,
  );

  /// The way back is faster and has almost no bounce.
  static const _returnSpring = SpringDescription(
    mass: 1,
    stiffness: 300,
    damping: 31,
  );

  static const _tolerance = Tolerance(distance: 0.0005, velocity: 0.005);

  /// A spring from [progress] to the destination, or back to the origin.
  ///
  /// Pass the [velocity] of the flight being interrupted, so the ghost keeps
  /// its momentum and slows down before it turns back.
  static Simulation simulation({
    required double progress,
    required double velocity,
    required bool toDestination,
  }) {
    return SpringSimulation(
      toDestination ? _outwardSpring : _returnSpring,
      progress,
      toDestination ? 1 : 0,
      velocity,
      snapToEnd: true,
      tolerance: _tolerance,
    );
  }

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderIncognitoGhostFlight(
      flight: flight,
      originKey: originKey,
      destinationKey: destinationKey,
      originColor: originColor,
      destinationColor: destinationColor,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderIncognitoGhostFlight renderObject,
  ) {
    renderObject
      ..flight = flight
      ..originKey = originKey
      ..destinationKey = destinationKey
      ..originColor = originColor
      ..destinationColor = destinationColor;
  }
}

class RenderIncognitoGhostFlight extends RenderBox {
  new({
    required this._flight,
    required this._originKey,
    required this._destinationKey,
    required this._originColor,
    required this._destinationColor,
  });

  /// The ghost covers the horizontal distance sooner than the vertical one,
  /// which bends its path. 1 would make the path straight.
  static const _pathBend = 1.6;

  /// The stretch of the flight over which the outline fills in.
  static const _fillStart = 0.13;
  static const _fillEnd = 0.48;

  /// Smear per unit of flight velocity, and its cap. A smear of 0.3 makes the
  /// ghost 30% longer and turns it by 0.3 radians.
  static const _smearPerVelocity = 0.05;
  static const _maxSmear = 0.3;

  /// How an overshoot past the destination becomes a squash, which makes the
  /// ghost wider and shorter.
  static const _squashFactor = 25.5;
  static const _squashExponent = 1.5;

  AnimationController get flight => _flight;
  AnimationController _flight;
  set flight(AnimationController value) {
    if (value == _flight) {
      return;
    }

    if (attached) {
      _flight.removeListener(markNeedsPaint);
      value.addListener(markNeedsPaint);
    }

    _flight = value;
    markNeedsPaint();
  }

  GlobalKey get originKey => _originKey;
  GlobalKey _originKey;
  set originKey(GlobalKey value) {
    if (value == _originKey) {
      return;
    }

    _originKey = value;
    markNeedsPaint();
  }

  GlobalKey get destinationKey => _destinationKey;
  GlobalKey _destinationKey;
  set destinationKey(GlobalKey value) {
    if (value == _destinationKey) {
      return;
    }

    _destinationKey = value;
    markNeedsPaint();
  }

  Color get originColor => _originColor;
  Color _originColor;
  set originColor(Color value) {
    if (value == _originColor) {
      return;
    }

    _originColor = value;
    markNeedsPaint();
  }

  Color get destinationColor => _destinationColor;
  Color _destinationColor;
  set destinationColor(Color value) {
    if (value == _destinationColor) {
      return;
    }

    _destinationColor = value;
    markNeedsPaint();
  }

  @override
  bool get sizedByParent => true;

  @override
  bool get isRepaintBoundary => true;

  @override
  Size computeDryLayout(BoxConstraints constraints) => constraints.biggest;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _flight.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _flight.removeListener(markNeedsPaint);
    super.detach();
  }

  /// The bounds of the box with [key] in this layer's coordinates. They include
  /// any transform on the box, like the scale of a pressed button.
  Rect? _boundsOf(GlobalKey key) {
    final box = key.currentContext?.findRenderObject();

    if (box is! RenderBox || !box.hasSize) {
      return null;
    }

    return MatrixUtils.transformRect(
      box.getTransformTo(this),
      Offset.zero & box.size,
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (!_flight.isAnimating) {
      return;
    }

    final origin = _boundsOf(_originKey);
    final destination = _boundsOf(_destinationKey);

    if (origin == null || destination == null) {
      return;
    }

    final progress = _flight.value;
    final velocity = _flight.velocity;
    final clampedProgress = clampDouble(progress, 0, 1);
    final distance = destination.center - origin.center;

    // Only the vertical position follows the spring past the ends, so the
    // ghost bounces straight up and down instead of along the path.
    final center =
        origin.center +
        Offset(
          distance.dx * (1 - math.pow(1 - clampedProgress, _pathBend)),
          distance.dy * progress,
        );

    final extent = lerpDouble(
      origin.shortestSide,
      destination.shortestSide,
      clampedProgress,
    )!;

    final fill = clampDouble(
      (progress - _fillStart) / (_fillEnd - _fillStart),
      0,
      1,
    );

    // The faster the ghost is, the more it leans, and the more it is stretched
    // along the direction it moves in.
    final smear = math.min(velocity.abs() * _smearPerVelocity, _maxSmear);
    final direction = Offset(
      distance.dx * _pathBend * math.pow(1 - clampedProgress, _pathBend - 1),
      distance.dy,
    ).direction;

    final squash =
        _squashFactor * math.pow(math.max(progress - 1, 0), _squashExponent);

    final canvas = context.canvas
      ..save()
      ..translate(offset.dx + center.dx, offset.dy + center.dy)
      ..scale(1 + squash, 1 / (1 + squash))
      ..rotate(direction)
      ..scale(1 + smear, 1 / (1 + smear))
      ..rotate(smear - direction)
      ..scale(extent / IncognitoGhost.extent)
      ..translate(-IncognitoGhost.extent / 2, -IncognitoGhost.extent / 2);

    IncognitoGhost.paint(
      canvas,
      color: Color.lerp(_originColor, _destinationColor, fill)!,
      fill: fill,
    );

    canvas.restore();
  }
}
