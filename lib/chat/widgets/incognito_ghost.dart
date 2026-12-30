import 'dart:math' as math;
import 'dart:ui';

/// Drawn in code and not as an SVG asset, because it turns from an outline into
/// a solid shape while it flies.
abstract final class IncognitoGhost {
  /// The paths below are in a 20 by 20 box, as in the SVG they come from.
  static const extent = 20.0;

  static const _strokeWidth = 1.25;

  static final _body = Path()
    ..moveTo(10, 3.625)
    ..cubicTo(6.479, 3.625, 3.625, 6.479, 3.625, 10)
    ..lineTo(3.625, 14.25)
    ..cubicTo(3.625, 15.424, 4.576, 16.375, 5.75, 16.375)
    ..cubicTo(6.197, 16.375, 7.429, 14.875, 7.875, 14.875)
    ..cubicTo(8.321, 14.875, 9.554, 16.375, 10, 16.375)
    ..cubicTo(10.446, 16.375, 11.679, 14.875, 12.125, 14.875)
    ..cubicTo(12.571, 14.875, 13.804, 16.375, 14.25, 16.375)
    ..cubicTo(15.424, 16.375, 16.375, 15.424, 16.375, 14.25)
    ..lineTo(16.375, 10)
    ..cubicTo(16.375, 6.479, 13.521, 3.625, 10, 3.625)
    ..close();

  static final _eyes = Path()
    ..addOval(Rect.fromCircle(center: const Offset(7.5, 10), radius: 1))
    ..addOval(Rect.fromCircle(center: const Offset(12.5, 10), radius: 1));

  static final Path _bodyWithoutEyes = Path.combine(
    PathOperation.difference,
    _body,
    _eyes,
  );

  /// Paints the ghost in a box of [extent] at the origin of the [canvas], so
  /// the canvas has to be moved and scaled first.
  ///
  /// The ghost is an outline with dots for eyes when [fill] is 0, and a solid
  /// shape with holes for eyes when it is 1.
  static void paint(
    Canvas canvas, {
    required Color color,
    required double fill,
  }) {
    if (fill > 0) {
      canvas.drawPath(
        _bodyWithoutEyes,
        Paint()..color = color.withValues(alpha: color.a * fill),
      );
    }

    if (fill < 1) {
      // The eyes stay bright until the body is almost solid, then fade fast.
      final eyesOpacity = 1 - math.pow(fill, 4);

      canvas.drawPath(
        _eyes,
        Paint()..color = color.withValues(alpha: color.a * eyesOpacity),
      );
    }

    canvas.drawPath(
      _body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _strokeWidth
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );
  }
}
