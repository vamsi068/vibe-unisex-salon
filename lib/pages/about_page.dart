import 'package:material_ui/material_ui.dart';
import '../models/salon_models.dart';
import '../state/salon_store.dart';
import '../theme/vibe_theme.dart';
import '../utils/external_links.dart';
import '../utils/vibe_icons.dart';
import '../widgets/vibe_decorations.dart';
import '../widgets/vibe_logo.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({
    super.key,
    required this.store,
    required this.data,
  });

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    final settings = data.settings;
    final aboutFeatures = store.featuresFor('why_choose_about');
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 920;

    return LuxuryDarkBackdrop(
      child: Column(
        children: [
          // 1. About Hero Section
          VibeContentWidth(
            padding: EdgeInsets.fromLTRB(24, isDesktop ? 44 : 28, 24, 48),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 48,
                        child: _AboutHeroLeft(store: store, settings: settings),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        flex: 52,
                        child: _AboutHeroArchImage(settings: settings),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _AboutHeroLeft(store: store, settings: settings),
                      const SizedBox(height: 28),
                      _AboutHeroArchImage(settings: settings),
                    ],
                  ),
          ),

          Container(height: 1, color: VibeColors.goldHairline),

          // 2. Our Story Section
          VibeContentWidth(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 52),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 46, child: _OurStoryPhotos(settings: settings)),
                      const SizedBox(width: 46),
                      Expanded(flex: 54, child: _OurStoryCopy(settings: settings)),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _OurStoryPhotos(settings: settings),
                      const SizedBox(height: 32),
                      _OurStoryCopy(settings: settings),
                    ],
                  ),
          ),

          Container(height: 1, color: VibeColors.goldHairline),

          // 3. Why Choose Us — The VIBE Difference
          VibeContentWidth(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 52),
            child: Column(
              children: [
                const VibeSectionEyebrow(label: 'WHY CHOOSE US'),
                const SizedBox(height: 10),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'The ',
                        style: VibeText.serif(size: 34, color: Colors.white),
                      ),
                      TextSpan(
                        text: settings.brandName,
                        style: VibeText.serif(
                          size: 34,
                          color: VibeColors.crimsonBright,
                          weight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text: ' Difference',
                        style: VibeText.serif(size: 34, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "We don't just style hair, we create experiences that leave you feeling your best.",
                  textAlign: TextAlign.center,
                  style: VibeText.body(
                    size: 13.5,
                    color: VibeColors.textMutedDark,
                  ),
                ),
                const SizedBox(height: 32),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth >= 920
                        ? 4
                        : constraints.maxWidth >= 560
                            ? 2
                            : 1;
                    const gap = 16.0;
                    final cardW =
                        (constraints.maxWidth - gap * (cols - 1)) / cols;
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        for (final f in aboutFeatures)
                          SizedBox(
                            width: cardW,
                            child: _DifferenceCard(feature: f),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),

          // 4. Stats Ribbon Strip
          _AboutStatsStrip(stats: data.stats),

          // 5. Meet Our Team — Our Expert Stylists
          VibeContentWidth(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 54),
            child: Column(
              children: [
                const VibeSectionEyebrow(label: 'MEET OUR TEAM'),
                const SizedBox(height: 10),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Our Expert ',
                        style: VibeText.serif(size: 34, color: Colors.white),
                      ),
                      TextSpan(
                        text: 'Stylists',
                        style: VibeText.serif(
                          size: 34,
                          color: VibeColors.goldBright,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Passionate professionals dedicated to bringing out the best in you.',
                  textAlign: TextAlign.center,
                  style: VibeText.body(
                    size: 13.5,
                    color: VibeColors.textMutedDark,
                  ),
                ),
                const SizedBox(height: 30),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth >= 960
                        ? 4
                        : constraints.maxWidth >= 580
                            ? 2
                            : 1;
                    const gap = 18.0;
                    final cardW =
                        (constraints.maxWidth - gap * (cols - 1)) / cols;
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        for (final stylist in data.stylists)
                          SizedBox(
                            width: cardW,
                            height: 290,
                            child: _StylistCard(stylist: stylist),
                          ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 44),

                // 6. Bottom CTA Banner Card
                _AboutCtaBanner(store: store, settings: settings),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutHeroLeft extends StatelessWidget {
  const _AboutHeroLeft({required this.store, required this.settings});

  final SalonStore store;
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 600;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const VibeSectionEyebrow(label: 'ABOUT VIBE', centered: false),
        const SizedBox(height: 16),
        Text(
          'Where Style',
          style: VibeText.serif(
            size: compact ? 40 : 54,
            color: Colors.white,
            height: 1.08,
          ),
        ),
        Text(
          'Meets Comfort',
          style: VibeText.serif(
            size: compact ? 40 : 54,
            color: VibeColors.goldBright,
            fontStyle: FontStyle.italic,
            height: 1.08,
          ),
        ),
        Text(
          '& Confidence',
          style: VibeText.serif(
            size: compact ? 40 : 54,
            color: Colors.white,
            height: 1.08,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          settings.aboutHeroDesc,
          style: VibeText.body(
            size: 14,
            color: VibeColors.textSecondaryDark,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            VibePrimaryButton(
              label: 'Visit Our Salon',
              onTap: () => store.navigateTo(SalonRoute.contact),
            ),
            VibeOutlineButton(
              label: 'Explore Services',
              trailingIcon: null,
              onTap: () => store.navigateTo(SalonRoute.services),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 18,
          runSpacing: 10,
          children: const [
            _MiniBadge(Icons.content_cut_rounded, 'Expert Stylists'),
            _MiniBadge(Icons.diamond_outlined, 'Premium Products'),
            _MiniBadge(Icons.favorite_rounded, 'Family Friendly'),
          ],
        ),
      ],
    );
  }
}

class _MiniBadge extends StatelessWidget {
  const _MiniBadge(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 17, color: VibeColors.gold),
        const SizedBox(width: 7),
        Text(
          label,
          style: VibeText.body(size: 12.5, color: VibeColors.textSecondaryDark),
        ),
      ],
    );
  }
}

class _AboutHeroArchImage extends StatelessWidget {
  const _AboutHeroArchImage({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 390,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 34,
            right: 0,
            top: 0,
            bottom: 14,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(175),
                  topRight: Radius.circular(175),
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
                border: Border.all(color: VibeColors.goldBorder, width: 1.4),
              ),
              clipBehavior: Clip.antiAlias,
              child: VibeNetworkImage(url: settings.aboutHeroImageUrl),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 24,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xEC140F0E),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: VibeColors.goldBorder, width: 1.1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.6),
                    blurRadius: 18,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const VibeEmblemMark(size: 32),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      5,
                      (_) => const Icon(
                        Icons.star_rounded,
                        size: 16,
                        color: VibeColors.goldBright,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    settings.rating.toStringAsFixed(1),
                    style: VibeText.body(
                      size: 16,
                      weight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Rated by Our Clients',
                    style: VibeText.body(
                      size: 11,
                      color: VibeColors.textMutedDark,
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

class _OurStoryPhotos extends StatelessWidget {
  const _OurStoryPhotos({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            top: 0,
            right: 40,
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
            left: 12,
            bottom: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xEB14100E),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: VibeColors.goldBorder, width: 1.0),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const VibeEmblemMark(size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'MODERN SALON\nINTERIOR',
                    style: VibeText.body(
                      size: 10,
                      weight: FontWeight.w600,
                      color: VibeColors.goldBright,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            width: 195,
            height: 175,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: VibeColors.goldBright, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.65),
                    blurRadius: 18,
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: VibeNetworkImage(url: settings.aboutStoryImage2),
            ),
          ),
        ],
      ),
    );
  }
}

class _OurStoryCopy extends StatelessWidget {
  const _OurStoryCopy({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const VibeSectionEyebrow(
          label: 'OUR STORY',
          centered: false,
          trailingLineOnly: true,
        ),
        const SizedBox(height: 12),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'A Passion for ',
                style: VibeText.serif(size: 32, color: Colors.white),
              ),
              TextSpan(
                text: 'Beauty,',
                style: VibeText.serif(
                  size: 32,
                  color: VibeColors.goldBright,
                  fontStyle: FontStyle.italic,
                ),
              ),
              TextSpan(
                text: '\nA Place for Everyone',
                style: VibeText.serif(size: 32, color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (final p in settings.storyParagraphs)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              p,
              style: VibeText.body(
                size: 13.5,
                color: VibeColors.textSecondaryDark,
                height: 1.65,
              ),
            ),
          ),
        const SizedBox(height: 6),
        for (final h in settings.storyHighlights)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 18,
                  color: VibeColors.gold,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    h,
                    style: VibeText.body(
                      size: 13.5,
                      weight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 14),
        Text(
          '— Team ${settings.brandName}',
          style: VibeText.script(size: 34, color: VibeColors.goldBright),
        ),
        Text(
          'Style • Care • Confidence',
          style: VibeText.body(size: 11.5, color: VibeColors.textMutedDark),
        ),
      ],
    );
  }
}

class _DifferenceCard extends StatelessWidget {
  const _DifferenceCard({required this.feature});
  final SalonFeature feature;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
      decoration: BoxDecoration(
        color: const Color(0xFF130F0E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: VibeColors.goldBorder, width: 1.0),
      ),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF1E1311),
              border: Border.all(color: VibeColors.gold, width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: VibeColors.crimson.withValues(alpha: 0.35),
                  blurRadius: 18,
                ),
              ],
            ),
            child: Icon(
              vibeIconForKey(feature.iconKey),
              size: 26,
              color: VibeColors.goldBright,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            feature.title,
            textAlign: TextAlign.center,
            style: VibeText.body(
              size: 15.5,
              weight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            feature.subtitle,
            textAlign: TextAlign.center,
            style: VibeText.body(
              size: 12.5,
              color: VibeColors.textMutedDark,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutStatsStrip extends StatelessWidget {
  const _AboutStatsStrip({required this.stats});
  final List<SalonStat> stats;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF15090A),
            Color(0xFF330C0E),
            Color(0xFF1C0C0D),
            Color(0xFF330C0E),
            Color(0xFF15090A),
          ],
        ),
        border: Border.symmetric(
          horizontal: BorderSide(color: VibeColors.goldBorder, width: 0.9),
        ),
      ),
      child: VibeContentWidth(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Wrap(
          alignment: WrapAlignment.spaceAround,
          runSpacing: 20,
          spacing: 28,
          children: [
            for (final s in stats)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (s.iconKey == 'groups') ...[
                    const Icon(
                      Icons.groups_rounded,
                      size: 30,
                      color: VibeColors.gold,
                    ),
                    const SizedBox(width: 12),
                  ],
                  Column(
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            s.value,
                            style: VibeText.serif(
                              size: 32,
                              weight: FontWeight.w700,
                              color: VibeColors.goldBright,
                            ),
                          ),
                          if (s.showStar)
                            const Padding(
                              padding: EdgeInsets.only(left: 4),
                              child: Icon(
                                Icons.star_rounded,
                                size: 22,
                                color: VibeColors.goldBright,
                              ),
                            ),
                        ],
                      ),
                      Text(
                        s.label,
                        style: VibeText.body(
                          size: 12.5,
                          color: VibeColors.textSecondaryDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _StylistCard extends StatelessWidget {
  const _StylistCard({required this.stylist});
  final Stylist stylist;

  @override
  Widget build(BuildContext context) {
    final hasImage = stylist.imageUrl.trim().isNotEmpty;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF14100E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: VibeColors.goldBorder, width: 1.0),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (hasImage)
            VibeNetworkImage(url: stylist.imageUrl)
          else
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1A1412), Color(0xFF110D0C)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: hasImage ? 0.30 : 0.12),
                  Colors.black.withValues(alpha: hasImage ? 0.90 : 0.72),
                ],
                stops: const [0.42, 0.7, 1.0],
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
              children: [
                Text(
                  stylist.name,
                  textAlign: TextAlign.center,
                  style: VibeText.body(
                    size: 15.5,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  stylist.role,
                  textAlign: TextAlign.center,
                  style: VibeText.body(
                    size: 11.5,
                    color: VibeColors.textSecondaryDark,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      vibeIconForKey(stylist.specialtyIcon),
                      size: 15,
                      color: VibeColors.gold,
                    ),
                    const SizedBox(width: 8),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () => ExternalLinks.openUrl(stylist.instagramUrl),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          size: 16,
                          color: VibeColors.crimsonBright,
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
    );
  }
}

class _AboutCtaBanner extends StatelessWidget {
  const _AboutCtaBanner({required this.store, required this.settings});

  final SalonStore store;
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 26),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF3E0A0D),
            Color(0xFF140E0E),
            Color(0xFF470D10),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VibeColors.goldBorder, width: 1.1),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 24,
        runSpacing: 18,
        children: [
          VibeLogo(
            brandName: settings.brandName,
            brandSubtitle: settings.brandSubtitle,
            scale: 0.9,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Ready for a ',
                      style: VibeText.serif(size: 26, color: Colors.white),
                    ),
                    TextSpan(
                      text: 'Fresh New Look?',
                      style: VibeText.serif(
                        size: 26,
                        color: VibeColors.goldBright,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Visit us today and experience the ${settings.brandName} difference.',
                style: VibeText.body(
                  size: 13,
                  color: VibeColors.textSecondaryDark,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              VibePrimaryButton(
                label: 'Book Your Appointment',
                onTap: () => store.navigateTo(SalonRoute.contact),
              ),
              const SizedBox(height: 10),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => ExternalLinks.callPhone(settings.phonePrimary),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.phone_rounded,
                          size: 15, color: VibeColors.goldBright),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'Call: ${settings.phonePrimary}, ${settings.phoneSecondary}',
                          style: VibeText.body(
                            size: 12.5,
                            weight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
