import 'package:material_ui/material_ui.dart';
import '../models/salon_models.dart';
import '../state/salon_store.dart';
import '../theme/vibe_theme.dart';
import '../utils/external_links.dart';
import 'vibe_decorations.dart';
import 'vibe_logo.dart';

class VibeFooter extends StatelessWidget {
  const VibeFooter({
    super.key,
    required this.store,
    required this.data,
  });

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  Widget build(BuildContext context) {
    final settings = data.settings;
    final footerServices = data.services.take(6).toList();
    final isWide = MediaQuery.sizeOf(context).width >= 820;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF080707),
        border: Border(
          top: BorderSide(color: VibeColors.goldBorder, width: 0.8),
        ),
      ),
      child: Column(
        children: [
          VibeContentWidth(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 32, child: _BrandColumn(settings: settings, store: store)),
                      const SizedBox(width: 28),
                      Expanded(flex: 20, child: _QuickLinksColumn(store: store)),
                      const SizedBox(width: 28),
                      Expanded(
                        flex: 22,
                        child: _ServicesColumn(services: footerServices, store: store),
                      ),
                      const SizedBox(width: 28),
                      Expanded(flex: 26, child: _ContactColumn(settings: settings)),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _BrandColumn(settings: settings, store: store),
                      const SizedBox(height: 28),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _QuickLinksColumn(store: store)),
                          const SizedBox(width: 20),
                          Expanded(
                            child: _ServicesColumn(services: footerServices, store: store),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      _ContactColumn(settings: settings),
                    ],
                  ),
          ),
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: VibeColors.goldHairline, width: 0.8),
              ),
            ),
            child: VibeContentWidth(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 8,
                children: [
                  Text(
                    settings.copyrightText,
                    style: VibeText.body(
                      size: 12,
                      color: VibeColors.textMutedDark,
                    ),
                  ),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'Crafted with ',
                        style: VibeText.body(size: 12, color: VibeColors.textMutedDark),
                      ),
                      const Icon(Icons.favorite, size: 13, color: VibeColors.crimsonBright),
                      Text(
                        ' for Style & Care.',
                        style: VibeText.body(size: 12, color: VibeColors.textMutedDark),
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

class _BrandColumn extends StatelessWidget {
  const _BrandColumn({required this.settings, required this.store});

  final SalonSettings settings;
  final SalonStore store;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        VibeLogo(
          brandName: settings.brandName,
          brandSubtitle: settings.brandSubtitle,
          scale: 0.95,
          onTap: () => store.navigateTo(SalonRoute.home),
        ),
        const SizedBox(height: 14),
        Text(
          settings.footerTagline,
          style: VibeText.body(
            size: 12.5,
            color: VibeColors.textMutedDark,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _SocialCircle(
              icon: Icons.camera_alt_outlined,
              tooltip: 'Instagram',
              onTap: () => ExternalLinks.openUrl(settings.instagramUrl),
            ),
            const SizedBox(width: 10),
            _SocialCircle(
              icon: Icons.facebook_rounded,
              tooltip: 'Facebook',
              onTap: () => ExternalLinks.openUrl(settings.facebookUrl),
            ),
            const SizedBox(width: 10),
            _SocialCircle(
              icon: Icons.play_arrow_rounded,
              tooltip: 'YouTube',
              onTap: () => ExternalLinks.openUrl(settings.youtubeUrl),
            ),
            const SizedBox(width: 10),
            _SocialCircle(
              icon: Icons.chat_bubble_outline_rounded,
              tooltip: 'WhatsApp',
              onTap: () => ExternalLinks.openUrl('https://wa.me/${settings.whatsappNumber}'),
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialCircle extends StatelessWidget {
  const _SocialCircle({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: VibeColors.cardDark,
              border: Border.all(color: VibeColors.goldBorder, width: 0.9),
            ),
            child: Icon(icon, size: 16, color: VibeColors.goldBright),
          ),
        ),
      ),
    );
  }
}

class _QuickLinksColumn extends StatelessWidget {
  const _QuickLinksColumn({required this.store});
  final SalonStore store;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Links',
          style: VibeText.body(
            size: 14.5,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 14),
        _FooterLink('Home', () => store.navigateTo(SalonRoute.home)),
        _FooterLink('About Us', () => store.navigateTo(SalonRoute.about)),
        _FooterLink('Services', () => store.navigateTo(SalonRoute.services)),
        _FooterLink('Gallery', () => store.navigateTo(SalonRoute.gallery)),
        _FooterLink('Contact', () => store.navigateTo(SalonRoute.contact)),
        _FooterLink('Book Appointment', () => store.navigateTo(SalonRoute.contact)),
      ],
    );
  }
}

class _ServicesColumn extends StatelessWidget {
  const _ServicesColumn({required this.services, required this.store});

  final List<SalonServiceItem> services;
  final SalonStore store;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Our Services',
          style: VibeText.body(
            size: 14.5,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 14),
        for (final srv in services)
          _FooterLink(
            srv.name,
            () => store.navigateTo(SalonRoute.services),
          ),
      ],
    );
  }
}

class _ContactColumn extends StatelessWidget {
  const _ContactColumn({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Us',
          style: VibeText.body(
            size: 14.5,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 14),
        _ContactRow(
          icon: Icons.phone_rounded,
          text: '${settings.phonePrimary}, ${settings.phoneSecondary}',
          onTap: () => ExternalLinks.callPhone(settings.phonePrimary),
        ),
        const SizedBox(height: 10),
        _ContactRow(
          icon: Icons.location_on_outlined,
          text: '${settings.addressLine1}\n${settings.addressLine2}',
          onTap: () => ExternalLinks.openUrl(settings.googleMapsUrl),
        ),
        const SizedBox(height: 10),
        _ContactRow(
          icon: Icons.schedule_rounded,
          text: settings.openingHoursDisplay,
        ),
        const SizedBox(height: 10),
        _ContactRow(
          icon: Icons.email_outlined,
          text: settings.email,
          onTap: () => ExternalLinks.sendEmail(settings.email),
        ),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink(this.label, this.onTap);

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              const Icon(
                Icons.chevron_right_rounded,
                size: 14,
                color: VibeColors.crimsonBright,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: VibeText.body(
                    size: 12.5,
                    color: VibeColors.textSecondaryDark,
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

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.text,
    this.onTap,
  });

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 15, color: VibeColors.gold),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: VibeText.body(
              size: 12.5,
              color: VibeColors.textSecondaryDark,
              height: 1.45,
            ),
          ),
        ),
      ],
    );

    if (onTap == null) return row;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: onTap, child: row),
    );
  }
}
