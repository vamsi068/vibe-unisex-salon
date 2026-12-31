import 'package:material_ui/material_ui.dart';
import '../models/salon_models.dart';
import '../theme/vibe_theme.dart';
import 'vibe_decorations.dart';

Future<void> showGalleryLightbox(
  BuildContext context, {
  required List<GalleryItem> items,
  required int initialIndex,
}) {
  return showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.88),
    builder: (_) => _GalleryLightboxDialog(
      items: items,
      initialIndex: initialIndex,
    ),
  );
}

class _GalleryLightboxDialog extends StatefulWidget {
  const _GalleryLightboxDialog({
    required this.items,
    required this.initialIndex,
  });

  final List<GalleryItem> items;
  final int initialIndex;

  @override
  State<_GalleryLightboxDialog> createState() => _GalleryLightboxDialogState();
}

class _GalleryLightboxDialogState extends State<_GalleryLightboxDialog> {
  late int _index = widget.initialIndex;

  void _prev() => setState(() {
        _index = (_index - 1 + widget.items.length) % widget.items.length;
      });

  void _next() => setState(() {
        _index = (_index + 1) % widget.items.length;
      });

  @override
  Widget build(BuildContext context) {
    final item = widget.items[_index];
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 860, maxHeight: 680),
        child: Container(
          decoration: BoxDecoration(
            color: VibeColors.cardDark,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: VibeColors.goldBorder, width: 1.1),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    VibeNetworkImage(url: item.imageUrl, fit: BoxFit.cover),
                    Positioned(
                      top: 14,
                      right: 14,
                      child: IconButton.filled(
                        onPressed: () => Navigator.of(context).pop(),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withValues(alpha: 0.65),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ),
                    if (widget.items.length > 1) ...[
                      Positioned(
                        left: 12,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: IconButton.filled(
                            onPressed: _prev,
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.black.withValues(alpha: 0.65),
                              foregroundColor: VibeColors.goldBright,
                            ),
                            icon: const Icon(Icons.chevron_left_rounded, size: 28),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 12,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: IconButton.filled(
                            onPressed: _next,
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.black.withValues(alpha: 0.65),
                              foregroundColor: VibeColors.goldBright,
                            ),
                            icon: const Icon(Icons.chevron_right_rounded, size: 28),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.categoryLabel.toUpperCase(),
                            style: VibeText.body(
                              size: 11,
                              weight: FontWeight.w600,
                              color: VibeColors.gold,
                              letterSpacing: 1.8,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            item.title,
                            style: VibeText.serif(size: 20, color: Colors.white),
                          ),
                          if (item.description.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              item.description,
                              style: VibeText.body(
                                size: 12.5,
                                color: VibeColors.textMutedDark,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Text(
                      '${_index + 1} / ${widget.items.length}',
                      style: VibeText.body(
                        size: 12,
                        color: VibeColors.goldBright,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
