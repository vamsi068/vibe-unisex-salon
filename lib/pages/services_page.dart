import 'package:material_ui/material_ui.dart';
import '../models/salon_models.dart';
import '../state/salon_store.dart';
import '../theme/vibe_theme.dart';
import '../utils/vibe_icons.dart';
import '../widgets/vibe_decorations.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({
    super.key,
    required this.store,
    required this.data,
  });

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    final settings = data.settings;
    final services = store.displayedServices;
    final trustBadges = store.featuresFor('services_trust');
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 920;
    final cols = width >= 1060
        ? 4
        : width >= 720
            ? 2
            : 1;

    return LuxuryDarkBackdrop(
      child: Column(
        children: [
          // 1. Hero Section
          VibeContentWidth(
            padding: EdgeInsets.fromLTRB(24, isDesktop ? 42 : 28, 24, 34),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 48,
                        child: _ServicesHeroLeft(settings: settings),
                      ),
                      const SizedBox(width: 28),
                      Expanded(
                        flex: 52,
                        child: _ServicesHeroImage(url: settings.servicesHeroImageUrl),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ServicesHeroLeft(settings: settings),
                      const SizedBox(height: 24),
                      _ServicesHeroImage(url: settings.servicesHeroImageUrl),
                    ],
                  ),
          ),

          // 2. Category Tabs (Men, Women, Hair, Skin, Bridal)
          VibeContentWidth(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 28),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                for (var i = 0; i < data.serviceCategories.length; i++)
                  _ServiceCategoryTabButton(
                    category: data.serviceCategories[i],
                    // Highlight first tab by default visually (or whichever user filtered)
                    isSelected: store.selectedServiceCategory ==
                            data.serviceCategories[i].slug ||
                        (store.selectedServiceCategory == null && i == 0),
                    onTap: () => store.selectServiceCategory(
                      data.serviceCategories[i].slug,
                    ),
                  ),
              ],
            ),
          ),

          // 3. 4x2 Services Card Grid
          VibeContentWidth(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 36),
            child: store.isFilteringServices
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: Center(
                      child: CircularProgressIndicator(color: VibeColors.gold),
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      const gap = 18.0;
                      final cardW = (constraints.maxWidth - gap * (cols - 1)) / cols;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (final srv in services)
                            SizedBox(
                              width: cardW,
                              child: _ServiceCatalogCard(
                                service: srv,
                                onBook: () => store.navigateTo(
                                  SalonRoute.contact,
                                  bookService: srv,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
          ),

          // 4. Bottom Offer & Trust Strip
          VibeContentWidth(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 56),
            child: _ServicesOfferBanner(
              settings: settings,
              trustBadges: trustBadges,
              onBookTap: () => store.navigateTo(SalonRoute.contact),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServicesHeroLeft extends StatelessWidget {
  const _ServicesHeroLeft({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 600;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Our',
          style: VibeText.script(
            size: compact ? 52 : 66,
            color: Colors.white,
            height: 0.9,
          ),
        ),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'SERV',
                style: VibeText.serif(
                  size: compact ? 44 : 62,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 3.5,
                  height: 1.0,
                ),
              ),
              TextSpan(
                text: 'ICES',
                style: VibeText.serif(
                  size: compact ? 44 : 62,
                  weight: FontWeight.w700,
                  color: VibeColors.crimsonBright,
                  letterSpacing: 3.5,
                  height: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Container(width: 44, height: 1, color: VibeColors.gold),
            const SizedBox(width: 6),
            Transform.rotate(
              angle: 0.785,
              child: Container(width: 6, height: 6, color: VibeColors.goldBright),
            ),
            const SizedBox(width: 6),
            Container(width: 110, height: 1, color: VibeColors.goldHairline),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          settings.servicesHeroDesc,
          style: VibeText.body(
            size: 14,
            color: VibeColors.textSecondaryDark,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 16,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: const [
            _HeroPillItem(icon: Icons.content_cut_rounded, label: 'Expert Stylists'),
            Text('•', style: TextStyle(color: VibeColors.gold)),
            _HeroPillItem(icon: Icons.verified_user_outlined, label: 'Premium Products'),
            Text('|', style: TextStyle(color: VibeColors.goldHairline)),
            _HeroPillItem(icon: Icons.favorite_rounded, label: 'For Everyone'),
          ],
        ),
      ],
    );
  }
}

class _HeroPillItem extends StatelessWidget {
  const _HeroPillItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 17, color: VibeColors.gold),
        const SizedBox(width: 6),
        Text(
          label,
          style: VibeText.body(size: 12.5, color: VibeColors.textSecondaryDark),
        ),
      ],
    );
  }
}

class _ServicesHeroImage extends StatelessWidget {
  const _ServicesHeroImage({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: VibeColors.goldBorder, width: 1.1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          VibeNetworkImage(url: url),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  VibeColors.obsidian.withValues(alpha: 0.78),
                  Colors.transparent,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCategoryTabButton extends StatefulWidget {
  const _ServiceCategoryTabButton({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final CategoryTab category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_ServiceCategoryTabButton> createState() =>
      _ServiceCategoryTabButtonState();
}

class _ServiceCategoryTabButtonState extends State<_ServiceCategoryTabButton> {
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
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 11),
          decoration: BoxDecoration(
            gradient: widget.isSelected ? VibeColors.activeTabGradient : null,
            color: widget.isSelected
                ? null
                : (_hovered ? const Color(0xFF1F1815) : const Color(0xFF14100F)),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.isSelected || _hovered
                  ? VibeColors.goldBright
                  : VibeColors.goldBorder,
              width: 1.0,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                vibeIconForKey(widget.category.iconKey),
                size: 18,
                color: widget.isSelected ? Colors.white : VibeColors.goldBright,
              ),
              const SizedBox(width: 9),
              Text(
                widget.category.name,
                style: VibeText.body(
                  size: 14,
                  weight: widget.isSelected ? FontWeight.w600 : FontWeight.w400,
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

class _ServiceCatalogCard extends StatefulWidget {
  const _ServiceCatalogCard({
    required this.service,
    required this.onBook,
  });

  final SalonServiceItem service;
  final VoidCallback onBook;

  @override
  State<_ServiceCatalogCard> createState() => _ServiceCatalogCardState();
}

class _ServiceCatalogCardState extends State<_ServiceCatalogCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, _hovered ? -5 : 0, 0),
        decoration: BoxDecoration(
          color: const Color(0xFF130F0E),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _hovered ? VibeColors.goldBright : VibeColors.goldBorder,
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: _hovered ? 0.55 : 0.35),
              blurRadius: _hovered ? 22 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 170,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  VibeNetworkImage(url: s.imageUrl),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          const Color(0xFF130F0E).withValues(alpha: 0.72),
                        ],
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  if (s.showImageIcon)
                    Positioned(
                      left: 12,
                      bottom: 10,
                      child: Icon(
                        vibeIconForKey(s.iconKey),
                        size: 20,
                        color: VibeColors.goldBright,
                      ),
                    ),
                  if (s.isMostLoved && s.badgeText != null)
                    Positioned(
                      right: 12,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xEB221810),
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(10),
                          ),
                          border: Border.all(color: VibeColors.gold, width: 1.0),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.workspace_premium_rounded,
                              size: 15,
                              color: VibeColors.goldBright,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              s.badgeText!.replaceAll(' ', '\n'),
                              textAlign: TextAlign.center,
                              style: VibeText.body(
                                size: 9.5,
                                weight: FontWeight.w700,
                                color: VibeColors.goldBright,
                                height: 1.15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.name,
                    style: VibeText.serif(
                      size: 21,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    height: 38,
                    child: Text(
                      s.shortDescription,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: VibeText.body(
                        size: 12,
                        color: VibeColors.textMutedDark,
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: VibeColors.goldHairline, height: 1),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                s.formattedPrice,
                                style: VibeText.body(
                                  size: 19,
                                  weight: FontWeight.w700,
                                  color: VibeColors.goldBright,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                s.priceSuffix,
                                style: VibeText.body(
                                  size: 11,
                                  color: VibeColors.textMutedDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      VibePrimaryButton(
                        label: 'Book',
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 7,
                        ),
                        fontSize: 12,
                        onTap: widget.onBook,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServicesOfferBanner extends StatelessWidget {
  const _ServicesOfferBanner({
    required this.settings,
    required this.trustBadges,
    required this.onBookTap,
  });

  final SalonSettings settings;
  final List<SalonFeature> trustBadges;
  final VoidCallback onBookTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF14100E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: VibeColors.goldBorder, width: 1.0),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 20,
        runSpacing: 16,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.card_giftcard_rounded,
                size: 30,
                color: VibeColors.goldBright,
              ),
              const SizedBox(width: 14),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${settings.offerStripHeadline} ',
                            style: VibeText.serif(size: 19, color: Colors.white),
                          ),
                          TextSpan(
                            text: settings.offerStripAccent,
                            style: VibeText.serif(
                              size: 19,
                              color: VibeColors.crimsonBright,
                              weight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      settings.offerStripSubtext,
                      style: VibeText.body(
                        size: 12,
                        color: VibeColors.textMutedDark,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 18,
            runSpacing: 10,
            children: [
              for (final badge in trustBadges)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      size: 17,
                      color: VibeColors.gold,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      badge.title,
                      style: VibeText.body(
                        size: 12.5,
                        color: VibeColors.textSecondaryDark,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          VibePrimaryButton(
            label: 'Book Your Slot',
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
            fontSize: 13,
            onTap: onBookTap,
          ),
        ],
      ),
    );
  }
}
