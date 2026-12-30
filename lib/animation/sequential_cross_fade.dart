import 'dart:ui';

import 'package:flutter/widgets.dart';

/// Shows [first] or [second] in the same place, and fades one out before it
/// fades the other in.
///
/// Both children stay mounted, and the widget is as big as the bigger one. If
/// [showSecond] changes mid-fade, each child carries on from its current
/// opacity.
class SequentialCrossFade extends StatefulWidget {
  const new({
    required this.showSecond,
    required this.first,
    required this.second,
    super.key,
  });

  final bool showSecond;

  final Widget first;

  final Widget second;

  @override
  State<SequentialCrossFade> createState() => _SequentialCrossFadeState();
}

class _SequentialCrossFadeState extends State<SequentialCrossFade>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: _Fade.duration,
    value: 1,
  );

  late final _firstFade = _Fade(end: widget.showSecond ? 0 : 1);
  late final _secondFade = _Fade(end: widget.showSecond ? 1 : 0);

  late final Animation<double> _firstOpacity = _controller.drive(_firstFade);
  late final Animation<double> _secondOpacity = _controller.drive(_secondFade);

  @override
  void didUpdateWidget(SequentialCrossFade oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.showSecond == oldWidget.showSecond) {
      return;
    }

    _firstFade
      ..begin = _firstOpacity.value
      ..end = widget.showSecond ? 0 : 1;
    _secondFade
      ..begin = _secondOpacity.value
      ..end = widget.showSecond ? 1 : 0;

    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        FadeTransition(opacity: _firstOpacity, child: widget.first),
        FadeTransition(opacity: _secondOpacity, child: widget.second),
      ],
    );
  }
}

/// Takes the opacity of one child from [begin] to [end].
///
/// Fading out starts right away and is linear. Fading in waits until the other
/// child is gone, then starts fast and eases out.
class _Fade extends Animatable<double> {
  new({required this.end}) : begin = end;

  static const duration = Duration(milliseconds: 920);

  static const _out = Interval(0, 125 / 920);
  static const _in = Interval(117 / 920, 1, curve: Curves.easeOutExpo);

  double begin;

  double end;

  @override
  double transform(double t) {
    final curve = end < begin ? _out : _in;

    return lerpDouble(begin, end, curve.transform(t))!;
  }
}
