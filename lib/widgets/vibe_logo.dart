import 'package:material_ui/material_ui.dart';
import '../theme/vibe_theme.dart';

/// Official VIBE monogram image + serif wordmark + tracked subtitle.
class VibeLogo extends StatelessWidget {
  const VibeLogo({
    super.key,
    required this.brandName,
    required this.brandSubtitle,
    this.scale = 1.0,
    this.onTap,
  });

  final String brandName;
  final String brandSubtitle;
  final double scale;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        VibeEmblemMark(size: 38 * scale),
        SizedBox(width: 9 * scale),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              brandName.toUpperCase(),
              style: VibeText.serif(
                size: 26 * scale,
                weight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 4.5 * scale,
                height: 0.95,
              ),
            ),
            SizedBox(height: 2 * scale),
            Text(
              brandSubtitle.toUpperCase(),
              style: VibeText.body(
                size: 7.5 * scale,
                weight: FontWeight.w600,
                color: VibeColors.crimsonBright,
                letterSpacing: 1.6 * scale,
                height: 1.0,
              ),
            ),
          ],
        ),
      ],
    );

    if (onTap == null) return content;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: onTap, child: content),
    );
  }
}

/// Official VIBE logo emblem used consistently across the entire web app.
class VibeEmblemMark extends StatelessWidget {
  const VibeEmblemMark({super.key, this.size = 38});

  final double size;

  static const String assetPath = 'assets/images/vibe_logo.png';

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      height: size,
      width: size * 1.22,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      semanticLabel: 'VIBE Logo',
    );
  }
}
