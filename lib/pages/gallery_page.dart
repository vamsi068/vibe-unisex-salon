import 'package:material_ui/material_ui.dart';
import '../models/salon_models.dart';
import '../state/salon_store.dart';
import '../theme/vibe_theme.dart';
import '../utils/external_links.dart';
import '../utils/vibe_icons.dart';
import '../widgets/gallery_lightbox.dart';
import '../widgets/vibe_decorations.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({
    super.key,
    required this.store,
    required this.data,
  });

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    final settings = data.settings;
    final items = store.displayedGallery;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 920;
    final gridCols = width >= 1040
        ? 4
        : width >= 680
            ? 2
            : 1;
    final igCols = width >= 960
        ? 5
        : width >= 620
            ? 3
            : 2;

    return LuxuryDarkBackdrop(
      showWatermark: true,
      child: Column(
        children: [
          // 1. Gallery Hero
          VibeContentWidth(
            padding: EdgeInsets.fromLTRB(24, isDesktop ? 44 : 28, 24, 34),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 46,
                        child: _GalleryHeroLeft(settings: settings),
                      ),
                      const SizedBox(width: 36),
                      Expanded(
                        flex: 54,
                        child: _GalleryHeroCollage(settings: settings),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _GalleryHeroLeft(settings: settings),
                      const SizedBox(height: 28),
                      _GalleryHeroCollage(settings: settings),
                    ],
                  ),
          ),

          Container(height: 1, color: VibeColors.goldHairline),

          // 2. Category Filter Pills (Salon, Haircuts, Makeover, Bridal)
          VibeContentWidth(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 26),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                for (var i = 0; i < data.galleryCategories.length; i++)
                  _GalleryFilterPill(
                    category: data.galleryCategories[i],
                    active: store.selectedGalleryCategory ==
                            data.galleryCategories[i].slug ||
                        (store.selectedGalleryCategory == null && i == 0),
                    onTap: () => store.selectGalleryCategory(
                      data.galleryCategories[i].slug,
                    ),
                  ),
              ],
            ),
          ),

          // 3. 4x2 Gallery Grid
          VibeContentWidth(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
            child: store.isFilteringGallery
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: Center(
                      child: CircularProgressIndicator(color: VibeColors.gold),
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      const gap = 16.0;
                      final cardW =
                          (constraints.maxWidth - gap * (gridCols - 1)) /
                              gridCols;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (var i = 0; i < items.length; i++)
                            SizedBox(
                              width: cardW,
                              height: 255,
                              child: _GalleryPhotoCard(
                                item: items[i],
                                onTap: () => showGalleryLightbox(
                                  context,
                                  items: items,
                                  initialIndex: i,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
          ),

          // 4. Follow Us on Instagram Section
          VibeContentWidth(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 58),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF1A1210),
                    border: Border.all(color: VibeColors.gold, width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: VibeColors.crimson.withValues(alpha: 0.35),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: VibeColors.crimsonBright,
                    size: 22,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Follow Us on ',
                      style: VibeText.serif(size: 28, color: Colors.white),
                    ),
                    Text(
                      'Instagram',
                      style: VibeText.script(
                        size: 40,
                        color: VibeColors.goldBright,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => ExternalLinks.openUrl(settings.instagramUrl),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: settings.instagramHandle,
                            style: VibeText.body(
                              size: 13,
                              weight: FontWeight.w500,
                              color: VibeColors.crimsonBright,
                            ),
                          ),
                          TextSpan(
                            text: '  |  Tag us to get featured',
                            style: VibeText.body(
                              size: 13,
                              color: VibeColors.textMutedDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                LayoutBuilder(
                  builder: (context, constraints) {
                    const gap = 14.0;
                    final tileW =
                        (constraints.maxWidth - gap * (igCols - 1)) / igCols;
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        for (final post in data.instagramPosts)
                          SizedBox(
                            width: tileW,
                            height: tileW * 0.84,
                            child: _InstagramTile(post: post),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GalleryHeroLeft extends StatelessWidget {
  const _GalleryHeroLeft({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 600;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const VibeSectionEyebrow(
          label: 'EXPERIENCE THE VIBE',
          centered: false,
          leadingLineOnly: true,
        ),
        const SizedBox(height: 16),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          children: [
            Text(
              'Our',
              style: VibeText.script(
                size: compact ? 58 : 76,
                color: Colors.white,
                height: 0.9,
              ),
            ),
            Text(
              'Gallery',
              style: VibeText.serif(
                size: compact ? 48 : 66,
                weight: FontWeight.w500,
                color: Colors.white,
                height: 0.95,
              ),
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.only(left: 72),
          child: GoldSwooshUnderline(width: 240, height: 14),
        ),
        const SizedBox(height: 18),
        Text(
          settings.galleryHeroDesc,
          style: VibeText.body(
            size: 14.5,
            color: VibeColors.textSecondaryDark,
            height: 1.65,
          ),
        ),
      ],
    );
  }
}

class _GalleryHeroCollage extends StatelessWidget {
  const _GalleryHeroCollage({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 310,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 34,
            top: 0,
            right: 26,
            bottom: 30,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: VibeColors.goldBorder, width: 1.3),
              ),
              clipBehavior: Clip.antiAlias,
              child: VibeNetworkImage(url: settings.galleryHeroImage1),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            width: 215,
            height: 155,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: VibeColors.goldBright, width: 1.3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.65),
                    blurRadius: 20,
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: VibeNetworkImage(url: settings.galleryHeroImage2),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xEB130F0E),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: VibeColors.goldBorder, width: 1.1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.auto_awesome_rounded,
                    color: VibeColors.goldBright,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        settings.clientsCountLabel,
                        style: VibeText.body(
                          size: 18,
                          weight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        'Happy Clients',
                        style: VibeText.body(
                          size: 11.5,
                          color: VibeColors.textSecondaryDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GalleryFilterPill extends StatelessWidget {
  const _GalleryFilterPill({
    required this.category,
    required this.active,
    required this.onTap,
  });

  final CategoryTab category;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
          decoration: BoxDecoration(
            gradient: active ? VibeColors.crimsonGradient : null,
            color: active ? null : const Color(0xFF14100E),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active ? VibeColors.goldBright : VibeColors.goldBorder,
              width: 1.0,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                vibeIconForKey(category.iconKey),
                size: 16,
                color: active ? Colors.white : VibeColors.goldBright,
              ),
              const SizedBox(width: 8),
              Text(
                category.name,
                style: VibeText.body(
                  size: 13.5,
                  weight: active ? FontWeight.w600 : FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GalleryPhotoCard extends StatefulWidget {
  const _GalleryPhotoCard({required this.item, required this.onTap});

  final GalleryItem item;
  final VoidCallback onTap;

  @override
  State<_GalleryPhotoCard> createState() => _GalleryPhotoCardState();
}

class _GalleryPhotoCardState extends State<_GalleryPhotoCard> {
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
          duration: const Duration(milliseconds: 220),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _hovered ? VibeColors.goldBright : VibeColors.goldBorder,
              width: 1.0,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedScale(
                scale: _hovered ? 1.06 : 1.0,
                duration: const Duration(milliseconds: 300),
                child: VibeNetworkImage(url: widget.item.imageUrl),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.25),
                      Colors.black.withValues(alpha: 0.86),
                    ],
                    stops: const [0.35, 0.65, 1.0],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.categoryLabel.toUpperCase(),
                      style: VibeText.body(
                        size: 10.5,
                        weight: FontWeight.w600,
                        color: VibeColors.goldBright,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Text(
                          '+ ',
                          style: TextStyle(
                            color: VibeColors.goldBright,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            widget.item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: VibeText.body(
                              size: 14,
                              weight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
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

class _InstagramTile extends StatefulWidget {
  const _InstagramTile({required this.post});
  final InstagramPost post;

  @override
  State<_InstagramTile> createState() => _InstagramTileState();
}

class _InstagramTileState extends State<_InstagramTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => ExternalLinks.openUrl(widget.post.postUrl),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hovered ? VibeColors.goldBright : VibeColors.goldBorder,
              width: 1.0,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedScale(
                scale: _hovered ? 1.06 : 1.0,
                duration: const Duration(milliseconds: 260),
                child: VibeNetworkImage(url: widget.post.imageUrl),
              ),
              Positioned(
                right: 8,
                bottom: 8,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    size: 15,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
