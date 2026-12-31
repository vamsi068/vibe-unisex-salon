import 'package:material_ui/material_ui.dart';
import '../theme/vibe_theme.dart';

/// Luxury dark obsidian background with subtle diagonal gold marble veins
/// and warm ambient spotlight glow.
class LuxuryDarkBackdrop extends StatelessWidget {
  const LuxuryDarkBackdrop({
    super.key,
    required this.child,
    this.showWatermark = false,
  });

  final Widget child;
  final bool showWatermark;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _MarbleBackdropPainter(showWatermark: showWatermark),
          ),
        ),
        child,
      ],
    );
  }
}

class _MarbleBackdropPainter extends CustomPainter {
  const _MarbleBackdropPainter({required this.showWatermark});

  final bool showWatermark;

  @override
  void paint(Canvas canvas, Size size) {
    final bgRect = Offset.zero & size;
    canvas.drawRect(bgRect, Paint()..color = VibeColors.obsidian);

    // Subtle warm radial glow behind hero focal points
    final glowPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.15, -0.2),
        radius: 0.95,
        colors: [
          const Color(0xFF422713).withValues(alpha: 0.30),
          const Color(0xFF280D0E).withValues(alpha: 0.22),
          Colors.transparent,
        ],
      ).createShader(bgRect);
    canvas.drawRect(bgRect, glowPaint);

    // Delicate gold-tinted marble veins
    final veinPaint = Paint()
      ..color = VibeColors.gold.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final path1 = Path()
      ..moveTo(0, size.height * 0.78)
      ..cubicTo(
        size.width * 0.25,
        size.height * 0.62,
        size.width * 0.62,
        size.height * 0.92,
        size.width,
        size.height * 0.56,
      );
    canvas.drawPath(path1, veinPaint);

    final veinPaint2 = Paint()
      ..color = VibeColors.goldBright.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9;

    final path2 = Path()
      ..moveTo(size.width * 0.1, 0)
      ..quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.35,
        size.width * 0.95,
        size.height * 0.18,
      );
    canvas.drawPath(path2, veinPaint2);
  }

  @override
  bool shouldRepaint(covariant _MarbleBackdropPainter oldDelegate) =>
      oldDelegate.showWatermark != showWatermark;
}

/// Signature curved gold-to-crimson swoosh underline under hero script words.
class GoldSwooshUnderline extends StatelessWidget {
  const GoldSwooshUnderline({
    super.key,
    this.width = 210,
    this.height = 14,
    this.includeRedTail = true,
  });

  final double width;
  final double height;
  final bool includeRedTail;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _GoldSwooshPainter(includeRedTail: includeRedTail),
    );
  }
}

class _GoldSwooshPainter extends CustomPainter {
  const _GoldSwooshPainter({required this.includeRedTail});
  final bool includeRedTail;

  @override
  void paint(Canvas canvas, Size size) {
    final goldPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          VibeColors.gold.withValues(alpha: 0.2),
          VibeColors.goldBright,
          VibeColors.gold,
          if (includeRedTail) VibeColors.crimsonBright else VibeColors.gold.withValues(alpha: 0.1),
        ],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height * 0.85)
      ..quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.05,
        size.width,
        size.height * 0.65,
      );
    canvas.drawPath(path, goldPaint);
  }

  @override
  bool shouldRepaint(covariant _GoldSwooshPainter oldDelegate) =>
      oldDelegate.includeRedTail != includeRedTail;
}

/// Crimson gradient pill/rounded CTA button matching VIBE's primary actions.
class VibePrimaryButton extends StatefulWidget {
  const VibePrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.leadingIcon,
    this.trailingIcon = Icons.arrow_forward_rounded,
    this.padding = const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
    this.borderRadius = 30,
    this.fontSize = 13.5,
    this.fullWidth = false,
    this.gradient,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final EdgeInsets padding;
  final double borderRadius;
  final double fontSize;
  final bool fullWidth;
  final Gradient? gradient;
  final bool isLoading;

  @override
  State<VibePrimaryButton> createState() => _VibePrimaryButtonState();
}

class _VibePrimaryButtonState extends State<VibePrimaryButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.onTap != null && !widget.isLoading;
    return MouseRegion(
      cursor: active ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: active ? widget.onTap : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: widget.fullWidth ? double.infinity : null,
          padding: widget.padding,
          decoration: BoxDecoration(
            gradient: widget.gradient ?? VibeColors.crimsonGradient,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: VibeColors.goldBright.withValues(alpha: _hovered ? 0.55 : 0.25),
              width: 0.9,
            ),
            boxShadow: [
              BoxShadow(
                color: (widget.gradient == VibeColors.whatsappGradient
                        ? VibeColors.whatsappDark
                        : VibeColors.crimson)
                    .withValues(alpha: _hovered ? 0.55 : 0.32),
                blurRadius: _hovered ? 18 : 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.isLoading) ...[
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 10),
              ] else if (widget.leadingIcon != null) ...[
                Icon(widget.leadingIcon, size: widget.fontSize + 3, color: Colors.white),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: VibeText.body(
                    size: widget.fontSize,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              if (widget.trailingIcon != null && !widget.isLoading) ...[
                const SizedBox(width: 8),
                Icon(widget.trailingIcon, size: widget.fontSize + 2, color: Colors.white),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Secondary dark pill button with luxury gold border.
class VibeOutlineButton extends StatefulWidget {
  const VibeOutlineButton({
    super.key,
    required this.label,
    required this.onTap,
    this.trailingIcon = Icons.arrow_forward_rounded,
    this.padding = const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
    this.fontSize = 13.5,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? trailingIcon;
  final EdgeInsets padding;
  final double fontSize;

  @override
  State<VibeOutlineButton> createState() => _VibeOutlineButtonState();
}

class _VibeOutlineButtonState extends State<VibeOutlineButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: _hovered
                ? VibeColors.gold.withValues(alpha: 0.14)
                : const Color(0xCC120E0D),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: _hovered ? VibeColors.goldBright : VibeColors.goldBorder,
              width: 1.0,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: VibeText.body(
                  size: widget.fontSize,
                  weight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(
                  widget.trailingIcon,
                  size: widget.fontSize + 2,
                  color: VibeColors.goldBright,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Centered max-width container used across every section for crisp desktop proportions.
class VibeContentWidth extends StatelessWidget {
  const VibeContentWidth({
    super.key,
    required this.child,
    this.maxWidth = 1200,
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Network image wrapper with elegant dark loading & fallback state.
class VibeNetworkImage extends StatelessWidget {
  const VibeNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
  });

  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    Widget img = Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          width: width,
          height: height,
          color: VibeColors.cardDarkElevated,
          child: const Center(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: VibeColors.gold,
              ),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stack) {
        return Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF211815), Color(0xFF100C0B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.content_cut_rounded,
              color: VibeColors.goldMuted,
              size: 28,
            ),
          ),
        );
      },
    );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: img);
    }
    return img;
  }
}

/// Decorative eyebrow label with flanking gold hairlines (`— OUR WORK —`).
class VibeSectionEyebrow extends StatelessWidget {
  const VibeSectionEyebrow({
    super.key,
    required this.label,
    this.centered = true,
    this.leadingLineOnly = false,
    this.trailingLineOnly = false,
    this.color = VibeColors.gold,
  });

  final String label;
  final bool centered;
  final bool leadingLineOnly;
  final bool trailingLineOnly;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final line = Container(
      width: 26,
      height: 1,
      color: color.withValues(alpha: 0.7),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: centered ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        if (!trailingLineOnly) ...[line, const SizedBox(width: 10)],
        Flexible(
          child: Text(
            label.toUpperCase(),
            textAlign: centered ? TextAlign.center : TextAlign.start,
            style: VibeText.body(
              size: 11.5,
              weight: FontWeight.w600,
              color: color,
              letterSpacing: 2.0,
            ),
          ),
        ),
        if (!leadingLineOnly) ...[const SizedBox(width: 10), line],
      ],
    );
  }
}
