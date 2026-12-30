import 'package:flutter/widgets.dart';
import 'package:vector_graphics/vector_graphics.dart';

class AppIcon extends StatelessWidget {
  const new({
    required this.asset,
    required this.color,
    this.size = 24,
    super.key,
  });

  final String asset;

  final Color color;

  final double size;

  @override
  Widget build(BuildContext context) {
    return VectorGraphic(
      loader: AssetBytesLoader(asset),
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
