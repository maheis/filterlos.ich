import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'models.dart';

class CategoryIcon extends StatelessWidget {
  const CategoryIcon({
    super.key,
    required this.category,
    required this.size,
    this.stealth = false,
  });

  final EmotionCategory category;
  final double size;
  final bool stealth;

  @override
  Widget build(BuildContext context) {
    final (asset, categoryColor) = switch (category.id) {
      'vent' => ('white_transparent_vent.svg', Color(category.colorValue)),
      'joy' => ('white_transparent_joy.svg', Color(category.colorValue)),
      'sadness' => (
        'white_transparent_sadness.svg',
        Color(category.colorValue),
      ),
      'thought' => ('white_transparent_thought.svg', Colors.white),
      'spark' => ('white_transparent_spark.svg', const Color(0xFFFFF176)),
      'chaos' => ('white_transparent_chaos.svg', Color(category.colorValue)),
      _ => ('', Colors.white),
    };
    final color = stealth ? const Color(0xFF777777) : categoryColor;

    return SvgPicture.asset(
      'assets/icons/$asset',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
  }
}
