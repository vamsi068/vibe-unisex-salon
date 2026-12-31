import 'package:material_ui/material_ui.dart';
import '../models/salon_models.dart';
import '../state/salon_store.dart';
import '../theme/vibe_theme.dart';
import '../utils/external_links.dart';
import '../utils/vibe_icons.dart';
import '../widgets/gallery_lightbox.dart';
import '../widgets/vibe_decorations.dart';
import '../widgets/vibe_logo.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.store,
    required this.data,
  });

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _HomeHeroSection(store: store, data: data),
        _OurServicesCreamSection(store: store, data: data),
        _WhyChooseUsDarkSection(store: store, data: data),
        _HomeGalleryAndReviewsSection(store: store, data: data),
      ],
    );
  }
}

// ============================================================================
// 1. HERO + OVERLAPPING GRAND OFFERS BAR
// ============================================================================
class _HomeHeroSection extends StatelessWidget {
  const _HomeHeroSection({required this.store, required this.data});

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    final settings = data.settings;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 920;

    return LuxuryDarkBackdrop(
      child: Column(
        children: [
          VibeContentWidth(
            padding: EdgeInsets.fromLTRB(24, isDesktop ? 42 : 28, 24, 34),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 48,
                        child: _HeroLeftContent(store: store, settings: settings),
                      ),
                      const SizedBox(width: 36),
                      Expanded(
                        flex: 52,
                        child: _HeroRightShowcase(settings: settings),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroLeftContent(store: store, settings: settings),
                      const SizedBox(height: 28),
                      _HeroRightShowcase(settings: settings),
                    ],
                  ),
          ),
          // Grand Offers Strip spanning transition from dark to cream
          Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 46,
                child: Container(color: VibeColors.cream),
              ),
              VibeContentWidth(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 14),
                child: _GrandOffersBar(
                  offers: data.offers,
                  onClaimTap: () => store.navigateTo(SalonRoute.contact),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroLeftContent extends StatelessWidget {
  const _HeroLeftContent({required this.store, required this.settings});

  final SalonStore store;
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 600;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        VibeSectionEyebrow(
          label: settings.homeHeroEyebrow,
          centered: false,
          leadingLineOnly: true,
        ),
        const SizedBox(height: 16),
        Text(
          'Look Good',
          style: VibeText.serif(
            size: isCompact ? 42 : 58,
            weight: FontWeight.w500,
            color: Colors.white,
            height: 1.05,
          ),
        ),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          children: [
            Text(
              'Feel',
              style: VibeText.script(
                size: isCompact ? 56 : 74,
                color: Colors.white,
                height: 0.95,
              ),
            ),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Vibe',
                    style: VibeText.serif(
                      size: isCompact ? 48 : 66,
                      weight: FontWeight.w700,
                      color: VibeColors.crimsonBright,
                      height: 0.95,
                    ),
                  ),
                  TextSpan(
                    text: '.',
                    style: VibeText.serif(
                      size: isCompact ? 48 : 66,
                      weight: FontWeight.w700,
                      color: VibeColors.goldBright,
                      height: 0.95,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.only(left: 28, top: 2),
          child: GoldSwooshUnderline(width: 240, height: 14),
        ),
        const SizedBox(height: 14),
        Text(
          'U N I S E X   F A M I L Y   S A L O N',
          style: VibeText.body(
            size: 13.5,
            weight: FontWeight.w500,
            color: VibeColors.textSecondaryDark,
            letterSpacing: 3.2,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          settings.homeHeroDesc,
          style: VibeText.body(
            size: 14,
            color: VibeColors.textMutedDark,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            VibePrimaryButton(
              label: 'Book Appointment',
              leadingIcon: Icons.calendar_month_rounded,
              trailingIcon: null,
              onTap: () => store.navigateTo(SalonRoute.contact),
            ),
            VibeOutlineButton(
              label: 'View Services',
              onTap: () => store.navigateTo(SalonRoute.services),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 22,
          runSpacing: 14,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _HeroMiniStat(
              icon: Icons.star_rounded,
              title: '${settings.rating.toStringAsFixed(1)} Rated',
              subtitle: 'Google Reviews',
            ),
            _VerticalGoldDivider(),
            _HeroMiniStat(
              icon: Icons.content_cut_rounded,
              title: settings.clientsCountLabel,
              subtitle: 'Happy Clients',
            ),
            _VerticalGoldDivider(),
            const _HeroMiniStat(
              icon: Icons.groups_rounded,
              title: 'For',
              subtitle: 'For Him • Her • Kids',
            ),
          ],
        ),
      ],
    );
  }
}

class _VerticalGoldDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 30, color: VibeColors.goldHairline);
  }
}

class _HeroMiniStat extends StatelessWidget {
  const _HeroMiniStat({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: VibeColors.gold),
        const SizedBox(width: 9),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: VibeText.body(
                size: 13.5,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              subtitle,
              style: VibeText.body(
                size: 11,
                color: VibeColors.textMutedDark,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroRightShowcase extends StatelessWidget {
  const _HeroRightShowcase({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 410,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(68),
                  topRight: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                border: Border.all(color: VibeColors.goldBorder, width: 1.4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.65),
                    blurRadius: 30,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  VibeNetworkImage(url: settings.heroImageUrl),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.35),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.55),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Floating bottom-left Luxury Interiors card
          Positioned(
            left: 18,
            bottom: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xE014100E),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: VibeColors.goldBorder, width: 1.0),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.eco_outlined, color: VibeColors.goldBright, size: 26),
                  const SizedBox(height: 6),
                  Text(
                    'Luxury Interiors',
                    style: VibeText.serif(size: 16, color: Colors.white),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Black Marble • Gold Accents',
                    style: VibeText.body(size: 10.5, color: VibeColors.textMutedDark),
                  ),
                ],
              ),
            ),
          ),
          // Floating bottom-right Walk-ins Welcome card
          Positioned(
            right: 16,
            bottom: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: const Color(0xE614100E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: VibeColors.goldBorder, width: 1.0),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const VibeEmblemMark(size: 26),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Walk-ins\nWelcome',
                        style: VibeText.body(
                          size: 12,
                          weight: FontWeight.w600,
                          color: Colors.white,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        settings.openingHoursShort,
                        style: VibeText.body(
                          size: 10,
                          color: VibeColors.goldBright,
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

class _GrandOffersBar extends StatelessWidget {
  const _GrandOffersBar({
    required this.offers,
    required this.onClaimTap,
  });

  final List<SalonOffer> offers;
  final VoidCallback onClaimTap;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 960;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF130F0E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: VibeColors.goldBorder, width: 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: isWide
          ? Row(
              children: [
                for (var i = 0; i < offers.length; i++) ...[
                  Expanded(child: _OfferTile(offer: offers[i])),
                  if (i < offers.length - 1)
                    Container(
                      width: 1,
                      height: 32,
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      color: VibeColors.goldHairline,
                    ),
                ],
                const SizedBox(width: 14),
                VibePrimaryButton(
                  label: 'Claim Offer',
                  trailingIcon: Icons.chevron_right_rounded,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                  fontSize: 13,
                  onTap: onClaimTap,
                ),
              ],
            )
          : Wrap(
              spacing: 20,
              runSpacing: 14,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final offer in offers) _OfferTile(offer: offer),
                VibePrimaryButton(
                  label: 'Claim Offer',
                  trailingIcon: Icons.chevron_right_rounded,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  fontSize: 13,
                  onTap: onClaimTap,
                ),
              ],
            ),
    );
  }
}

class _OfferTile extends StatelessWidget {
  const _OfferTile({required this.offer});
  final SalonOffer offer;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(vibeIconForKey(offer.iconKey), size: 22, color: VibeColors.gold),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                offer.title,
                style: VibeText.body(
                  size: 11.5,
                  weight: FontWeight.w700,
                  color: VibeColors.goldBright,
                  letterSpacing: 0.7,
                ),
              ),
              Text(
                offer.subtitle,
                style: VibeText.body(
                  size: 12,
                  color: VibeColors.textSecondaryDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// 2. OUR SERVICES SECTION (CREAM BACKGROUND, 5 DARK CARDS)
// ============================================================================
class _OurServicesCreamSection extends StatelessWidget {
  const _OurServicesCreamSection({required this.store, required this.data});

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    final featured = store.homeFeaturedServices;
    final width = MediaQuery.sizeOf(context).width;
    final cols = width >= 1060
        ? 5
        : width >= 720
            ? 3
            : width >= 480
                ? 2
                : 1;

    return Container(
      width: double.infinity,
      color: VibeColors.cream,
      padding: const EdgeInsets.symmetric(vertical: 54),
      child: VibeContentWidth(
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    children: [
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            'Our ',
                            style: VibeText.serif(
                              size: 38,
                              color: VibeColors.textPrimaryLight,
                            ),
                          ),
                          Text(
                            'Services',
                            style: VibeText.script(
                              size: 50,
                              color: VibeColors.crimson,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      const VibeSectionEyebrow(
                        label: 'Expert care for every look, every occasion.',
                        color: VibeColors.textSecondaryLight,
                      ),
                    ],
                  ),
                  if (width >= 740)
                    Positioned(
                      right: 0,
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () => store.navigateTo(SalonRoute.services),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View All Services',
                                style: VibeText.body(
                                  size: 13,
                                  weight: FontWeight.w600,
                                  color: VibeColors.crimson,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.chevron_right_rounded,
                                size: 18,
                                color: VibeColors.crimson,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            LayoutBuilder(
              builder: (context, constraints) {
                const gap = 16.0;
                final cardWidth = (constraints.maxWidth - gap * (cols - 1)) / cols;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final srv in featured)
                      SizedBox(
                        width: cardWidth,
                        child: _HomeServiceCard(
                          service: srv,
                          onTap: () => store.navigateTo(
                            SalonRoute.contact,
                            bookService: srv,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeServiceCard extends StatefulWidget {
  const _HomeServiceCard({required this.service, required this.onTap});

  final SalonServiceItem service;
  final VoidCallback onTap;

  @override
  State<_HomeServiceCard> createState() => _HomeServiceCardState();
}

class _HomeServiceCardState extends State<_HomeServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(0, _hovered ? -5 : 0, 0),
          decoration: BoxDecoration(
            color: VibeColors.obsidianSoft,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _hovered ? VibeColors.goldBright : VibeColors.goldBorder,
              width: 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: _hovered ? 0.30 : 0.16),
                blurRadius: _hovered ? 20 : 12,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              SizedBox(
                height: 148,
                width: double.infinity,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: VibeNetworkImage(url: s.imageUrl),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              VibeColors.obsidianSoft.withValues(alpha: 0.9),
                            ],
                            begin: Alignment.center,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: -18,
                      child: Center(
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: VibeColors.obsidianSoft,
                            border: Border.all(
                              color: VibeColors.gold,
                              width: 1.2,
                            ),
                          ),
                          child: Icon(
                            vibeIconForKey(s.iconKey),
                            size: 19,
                            color: VibeColors.goldBright,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 26, 14, 18),
                child: Column(
                  children: [
                    Text(
                      s.homeName,
                      textAlign: TextAlign.center,
                      style: VibeText.serif(
                        size: 19,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      s.homeDescription,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: VibeText.body(
                        size: 11.5,
                        color: VibeColors.textMutedDark,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'From ',
                          style: VibeText.body(
                            size: 12,
                            color: VibeColors.textSecondaryDark,
                          ),
                        ),
                        Text(
                          s.formattedHomePrice,
                          style: VibeText.body(
                            size: 13.5,
                            weight: FontWeight.w700,
                            color: VibeColors.crimsonBright,
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 16,
                          color: VibeColors.gold,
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

// ============================================================================
// 3. WHY CHOOSE US DARK BANNER
// ============================================================================
class _WhyChooseUsDarkSection extends StatelessWidget {
  const _WhyChooseUsDarkSection({required this.store, required this.data});

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    final settings = data.settings;
    final features = store.featuresFor('why_choose_home');
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return LuxuryDarkBackdrop(
      child: VibeContentWidth(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 54),
        child: isDesktop
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 38, child: _WhyChoosePhotos(settings: settings)),
                  const SizedBox(width: 44),
                  Expanded(
                    flex: 62,
                    child: _WhyChooseCopy(
                      store: store,
                      settings: settings,
                      features: features,
                      stats: data.stats,
                    ),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _WhyChoosePhotos(settings: settings),
                  const SizedBox(height: 32),
                  _WhyChooseCopy(
                    store: store,
                    settings: settings,
                    features: features,
                    stats: data.stats,
                  ),
                ],
              ),
      ),
    );
  }
}

class _WhyChoosePhotos extends StatelessWidget {
  const _WhyChoosePhotos({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 290,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            top: 0,
            right: 52,
            bottom: 24,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: VibeColors.goldBorder, width: 1.2),
              ),
              clipBehavior: Clip.antiAlias,
              child: VibeNetworkImage(url: settings.aboutStoryImage1),
            ),
          ),
          Positioned(
            right: 0,
            top: 26,
            bottom: 44,
            width: 155,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: VibeColors.goldBright, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.6),
                    blurRadius: 18,
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: VibeNetworkImage(url: settings.aboutStoryImage2),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B0E14), Color(0xFF3E080A)],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: VibeColors.goldBorder, width: 1.0),
              ),
              child: Column(
                children: [
                  VibeLogo(
                    brandName: settings.brandName,
                    brandSubtitle: settings.brandSubtitle,
                    scale: 0.56,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Since ${settings.establishedYear}',
                    style: VibeText.body(
                      size: 10.5,
                      color: VibeColors.goldBright,
                      weight: FontWeight.w500,
                    ),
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

class _WhyChooseCopy extends StatelessWidget {
  const _WhyChooseCopy({
    required this.store,
    required this.settings,
    required this.features,
    required this.stats,
  });

  final SalonStore store;
  final SalonSettings settings;
  final List<SalonFeature> features;
  final List<SalonStat> stats;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'WHY CHOOSE US',
          style: VibeText.body(
            size: 11.5,
            weight: FontWeight.w600,
            color: VibeColors.gold,
            letterSpacing: 2.2,
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'More Than a Salon, ',
                style: VibeText.serif(size: 30, color: Colors.white),
              ),
              TextSpan(
                text: "It's Your Vibe.",
                style: VibeText.serif(
                  size: 30,
                  color: VibeColors.crimsonBright,
                  weight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          settings.whyChooseHomeDesc,
          style: VibeText.body(
            size: 13.5,
            color: VibeColors.textMutedDark,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final twoCol = constraints.maxWidth >= 420;
            final itemWidth =
                twoCol ? (constraints.maxWidth - 20) / 2 : constraints.maxWidth;
            return Wrap(
              spacing: 20,
              runSpacing: 14,
              children: [
                for (final f in features)
                  SizedBox(
                    width: itemWidth,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                            color: VibeColors.gold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                f.title,
                                style: VibeText.body(
                                  size: 13.5,
                                  weight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                f.subtitle,
                                style: VibeText.body(
                                  size: 11.5,
                                  color: VibeColors.textMutedDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 22,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            VibePrimaryButton(
              label: 'Know More About Us',
              trailingIcon: Icons.chevron_right_rounded,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
              fontSize: 13,
              onTap: () => store.navigateTo(SalonRoute.about),
            ),
            for (var i = 0; i < stats.length; i++) ...[
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        stats[i].value,
                        style: VibeText.body(
                          size: 20,
                          weight: FontWeight.w700,
                          color: VibeColors.goldBright,
                        ),
                      ),
                      if (stats[i].showStar)
                        const Icon(
                          Icons.star_rounded,
                          size: 18,
                          color: VibeColors.goldBright,
                        ),
                    ],
                  ),
                  Text(
                    stats[i].shortLabel,
                    style: VibeText.body(
                      size: 11,
                      color: VibeColors.textMutedDark,
                    ),
                  ),
                ],
              ),
              if (i < stats.length - 1)
                Container(width: 1, height: 30, color: VibeColors.goldHairline),
            ],
          ],
        ),
      ],
    );
  }
}

// ============================================================================
// 4. SALON GALLERY STRIP + TESTIMONIALS CAROUSEL + INLINE BOOKING FORM
// ============================================================================
class _HomeGalleryAndReviewsSection extends StatelessWidget {
  const _HomeGalleryAndReviewsSection({required this.store, required this.data});

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    final gallery = store.homeGalleryItems;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 900;
    final cols = width >= 1020
        ? 5
        : width >= 640
            ? 3
            : 2;

    return Container(
      width: double.infinity,
      color: VibeColors.cream,
      padding: const EdgeInsets.symmetric(vertical: 54),
      child: VibeContentWidth(
        child: Column(
          children: [
            const VibeSectionEyebrow(
              label: 'OUR WORK',
              color: VibeColors.crimson,
            ),
            const SizedBox(height: 6),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Salon ',
                  style: VibeText.serif(
                    size: 34,
                    color: VibeColors.textPrimaryLight,
                  ),
                ),
                Text(
                  'Gallery',
                  style: VibeText.script(
                    size: 46,
                    color: VibeColors.crimson,
                  ),
                ),
              ],
            ),
            Text(
              'Real transformations. Real vibes.',
              style: VibeText.body(
                size: 12.5,
                color: VibeColors.textSecondaryLight,
              ),
            ),
            const SizedBox(height: 26),
            LayoutBuilder(
              builder: (context, constraints) {
                const gap = 14.0;
                final itemW = (constraints.maxWidth - gap * (cols - 1)) / cols;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (var i = 0; i < gallery.length; i++)
                      SizedBox(
                        width: itemW,
                        height: 155,
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () => showGalleryLightbox(
                              context,
                              items: gallery,
                              initialIndex: i,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: VibeColors.goldBorder,
                                  width: 1.0,
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  VibeNetworkImage(url: gallery[i].imageUrl),
                                  Positioned(
                                    right: 8,
                                    bottom: 8,
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(alpha: 0.55),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Icon(
                                        Icons.fullscreen_rounded,
                                        size: 15,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 44),
            isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 44,
                        child: _TestimonialsCard(testimonials: data.testimonials),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        flex: 56,
                        child: _HomeInlineBookingCard(store: store, data: data),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _TestimonialsCard(testimonials: data.testimonials),
                      const SizedBox(height: 24),
                      _HomeInlineBookingCard(store: store, data: data),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}

class _TestimonialsCard extends StatefulWidget {
  const _TestimonialsCard({required this.testimonials});
  final List<Testimonial> testimonials;

  @override
  State<_TestimonialsCard> createState() => _TestimonialsCardState();
}

class _TestimonialsCardState extends State<_TestimonialsCard> {
  int _activeIndex = 0;

  void _next() {
    if (widget.testimonials.isEmpty) return;
    setState(() {
      _activeIndex = (_activeIndex + 1) % widget.testimonials.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.testimonials.isEmpty) return const SizedBox.shrink();
    final t = widget.testimonials[_activeIndex];
    return Container(
      constraints: const BoxConstraints(minHeight: 332),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: VibeColors.obsidianSoft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: VibeColors.goldBorder, width: 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '“',
                    style: VibeText.serif(
                      size: 46,
                      color: VibeColors.gold,
                      height: 0.8,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'What Our ',
                            style: VibeText.serif(size: 26, color: Colors.white),
                          ),
                          TextSpan(
                            text: 'Clients ',
                            style: VibeText.script(
                              size: 36,
                              color: VibeColors.crimsonBright,
                            ),
                          ),
                          TextSpan(
                            text: 'Say',
                            style: VibeText.serif(size: 26, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                child: Text(
                  t.quote,
                  key: ValueKey(t.id),
                  style: VibeText.body(
                    size: 13.5,
                    color: VibeColors.textSecondaryDark,
                    fontStyle: FontStyle.italic,
                    height: 1.65,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: List.generate(
                  t.rating,
                  (_) => const Padding(
                    padding: EdgeInsets.only(right: 3),
                    child: Icon(
                      Icons.star_rounded,
                      size: 18,
                      color: VibeColors.goldBright,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              ClipOval(
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: VibeNetworkImage(url: t.avatarUrl),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.clientName,
                      style: VibeText.body(
                        size: 14,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      t.clientRole,
                      style: VibeText.body(
                        size: 11.5,
                        color: VibeColors.textMutedDark,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < widget.testimonials.length; i++)
                    GestureDetector(
                      onTap: () => setState(() => _activeIndex = i),
                      child: Container(
                        width: i == _activeIndex ? 16 : 6,
                        height: 6,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          color: i == _activeIndex
                              ? VibeColors.crimsonBright
                              : VibeColors.goldHairline,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  const SizedBox(width: 6),
                  IconButton(
                    onPressed: _next,
                    icon: const Icon(
                      Icons.chevron_right_rounded,
                      color: VibeColors.goldBright,
                    ),
                    visualDensity: VisualDensity.compact,
                    tooltip: 'Next review',
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HomeInlineBookingCard extends StatefulWidget {
  const _HomeInlineBookingCard({required this.store, required this.data});

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  State<_HomeInlineBookingCard> createState() => _HomeInlineBookingCardState();
}

class _HomeInlineBookingCardState extends State<_HomeInlineBookingCard> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  SalonServiceItem? _selectedService;
  DateTime? _selectedDate;
  String? _selectedTime;
  bool _submitting = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedService == null || _selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a service, date, and time slot.')),
      );
      return;
    }

    setState(() => _submitting = true);
    final req = AppointmentRequest(
      customerName: _nameCtrl.text,
      phoneNumber: _phoneCtrl.text,
      serviceId: _selectedService!.id,
      serviceName: _selectedService!.name,
      preferredDate: _selectedDate!,
      preferredTime: _selectedTime!,
      bookingSource: 'home_page',
    );

    try {
      await widget.store.submitAppointment(req);
      if (!mounted) return;
      _nameCtrl.clear();
      _phoneCtrl.clear();
      setState(() {
        _selectedService = null;
        _selectedDate = null;
        _selectedTime = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: VibeColors.whatsappDark,
          content: Text('Appointment booked! We will confirm your slot shortly.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: VibeColors.crimsonDark,
          content: Text('Booking failed: $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  InputDecoration _inputDeco(String hint, {IconData? suffix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: VibeText.body(size: 12.5, color: VibeColors.textMutedLight),
      filled: true,
      fillColor: const Color(0xFFFAF8F5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      suffixIcon: suffix != null
          ? Icon(suffix, size: 17, color: VibeColors.textMutedLight)
          : null,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFE2DAD0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFE2DAD0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: VibeColors.crimson, width: 1.2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = widget.data.settings;
    final dateText = _selectedDate == null
        ? 'Preferred Date'
        : '${_selectedDate!.day.toString().padLeft(2, '0')} / ${_selectedDate!.month.toString().padLeft(2, '0')} / ${_selectedDate!.year}';

    return Container(
      constraints: const BoxConstraints(minHeight: 332),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE9E0D4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Book Your Appointment',
              style: VibeText.serif(
                size: 25,
                color: VibeColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              'Fill the form and we will confirm your slot.',
              style: VibeText.body(
                size: 12.5,
                color: VibeColors.textSecondaryLight,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _nameCtrl,
                    style: VibeText.body(size: 13, color: VibeColors.textPrimaryLight),
                    decoration: _inputDeco('Your Name'),
                    validator: (v) =>
                        (v == null || v.trim().length < 2) ? 'Enter your name' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    style: VibeText.body(size: 13, color: VibeColors.textPrimaryLight),
                    decoration: _inputDeco('Phone Number'),
                    validator: (v) =>
                        (v == null || v.trim().length < 7) ? 'Enter valid phone' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final narrow = constraints.maxWidth < 460;
                final serviceDrop = DropdownButtonFormField<SalonServiceItem>(
                  initialValue: _selectedService,
                  isExpanded: true,
                  dropdownColor: Colors.white,
                  style: VibeText.body(size: 12.5, color: VibeColors.textPrimaryLight),
                  decoration: _inputDeco('Select Service'),
                  items: [
                    for (final s in widget.data.services)
                      DropdownMenuItem(value: s, child: Text(s.name)),
                  ],
                  onChanged: (v) => setState(() => _selectedService = v),
                );
                final dateField = InkWell(
                  onTap: _pickDate,
                  borderRadius: BorderRadius.circular(8),
                  child: InputDecorator(
                    decoration: _inputDeco(
                      'Preferred Date',
                      suffix: Icons.calendar_today_outlined,
                    ),
                    child: Text(
                      dateText,
                      style: VibeText.body(
                        size: 12.5,
                        color: _selectedDate == null
                            ? VibeColors.textMutedLight
                            : VibeColors.textPrimaryLight,
                      ),
                    ),
                  ),
                );
                final timeDrop = DropdownButtonFormField<String>(
                  initialValue: _selectedTime,
                  isExpanded: true,
                  dropdownColor: Colors.white,
                  style: VibeText.body(size: 12.5, color: VibeColors.textPrimaryLight),
                  decoration: _inputDeco('Preferred Time'),
                  items: [
                    for (final slot in widget.data.timeSlots)
                      DropdownMenuItem(
                        value: slot.slotLabel,
                        child: Text(slot.slotLabel),
                      ),
                  ],
                  onChanged: (v) => setState(() => _selectedTime = v),
                );

                if (narrow) {
                  return Column(
                    children: [
                      serviceDrop,
                      const SizedBox(height: 12),
                      dateField,
                      const SizedBox(height: 12),
                      timeDrop,
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(flex: 36, child: serviceDrop),
                    const SizedBox(width: 10),
                    Expanded(flex: 34, child: dateField),
                    const SizedBox(width: 10),
                    Expanded(flex: 30, child: timeDrop),
                  ],
                );
              },
            ),
            const SizedBox(height: 18),
            VibePrimaryButton(
              label: 'Book Appointment',
              trailingIcon: Icons.chevron_right_rounded,
              borderRadius: 10,
              fullWidth: true,
              isLoading: _submitting,
              onTap: _submit,
            ),
            const SizedBox(height: 14),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => ExternalLinks.callPhone(settings.phonePrimary),
                child: Row(
                  children: [
                    const Icon(Icons.phone_in_talk_rounded,
                        size: 15, color: VibeColors.crimson),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Or call us: ${settings.phonePrimary}, ${settings.phoneSecondary}',
                        style: VibeText.body(
                          size: 12,
                          weight: FontWeight.w500,
                          color: VibeColors.textSecondaryLight,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
