import 'package:material_ui/material_ui.dart';
import '../models/salon_models.dart';
import '../state/salon_store.dart';
import '../theme/vibe_theme.dart';
import '../utils/external_links.dart';
import 'vibe_decorations.dart';
import 'vibe_logo.dart';

class VibeNavbar extends StatelessWidget {
  const VibeNavbar({
    super.key,
    required this.store,
    required this.settings,
    required this.onOpenDrawer,
  });

  final SalonStore store;
  final SalonSettings settings;
  final VoidCallback onOpenDrawer;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 1060;
    final isMedium = width >= 760;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xF50B0909),
        border: Border(
          bottom: BorderSide(color: VibeColors.goldHairline, width: 0.9),
        ),
      ),
      child: VibeContentWidth(
        maxWidth: 1260,
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 24 : 16,
          vertical: 14,
        ),
        child: Row(
          children: [
            VibeLogo(
              brandName: settings.brandName,
              brandSubtitle: settings.brandSubtitle,
              scale: isDesktop ? 0.88 : 0.78,
              onTap: () => store.navigateTo(SalonRoute.home),
            ),
            const Spacer(),
            if (isMedium) ...[
              _NavItem(
                label: 'Home',
                active: store.currentRoute == SalonRoute.home,
                onTap: () => store.navigateTo(SalonRoute.home),
              ),
              _NavDot(visible: isDesktop),
              _NavItem(
                label: 'About',
                active: store.currentRoute == SalonRoute.about,
                onTap: () => store.navigateTo(SalonRoute.about),
              ),
              _NavDot(visible: isDesktop),
              _NavItem(
                label: 'Services',
                active: store.currentRoute == SalonRoute.services,
                onTap: () => store.navigateTo(SalonRoute.services),
              ),
              _NavDot(visible: isDesktop),
              _NavItem(
                label: 'Gallery',
                active: store.currentRoute == SalonRoute.gallery,
                onTap: () => store.navigateTo(SalonRoute.gallery),
              ),
              _NavDot(visible: isDesktop),
              _NavItem(
                label: 'Contact',
                active: store.currentRoute == SalonRoute.contact,
                onTap: () => store.navigateTo(SalonRoute.contact),
              ),
              const Spacer(),
            ],
            if (width >= 1220) ...[
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: VibeColors.cardDarkElevated,
                  border: Border.all(color: VibeColors.goldBorder, width: 0.9),
                ),
                child: const Icon(
                  Icons.phone_in_talk_rounded,
                  size: 15,
                  color: VibeColors.goldBright,
                ),
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => ExternalLinks.callPhone(settings.phonePrimary),
                      child: Text(
                        settings.phonePrimary,
                        style: VibeText.body(
                          size: 11.5,
                          weight: FontWeight.w600,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () =>
                          ExternalLinks.callPhone(settings.phoneSecondary),
                      child: Text(
                        settings.phoneSecondary,
                        style: VibeText.body(
                          size: 11.5,
                          weight: FontWeight.w500,
                          color: VibeColors.goldBright,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
            ],
            if (isMedium)
              VibePrimaryButton(
                label: 'Book Appointment',
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 15 : 12,
                  vertical: 10,
                ),
                fontSize: 12.5,
                onTap: () => store.navigateTo(SalonRoute.contact),
              )
            else
              IconButton(
                onPressed: onOpenDrawer,
                icon: const Icon(Icons.menu_rounded, color: VibeColors.goldBright, size: 28),
                tooltip: 'Menu',
              ),
          ],
        ),
      ),
    );
  }
}

class _NavDot extends StatelessWidget {
  const _NavDot({required this.visible});
  final bool visible;

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox(width: 10);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        width: 3,
        height: 3,
        decoration: BoxDecoration(
          color: VibeColors.crimsonBright.withValues(alpha: 0.7),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  const _NavItem({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.active || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: VibeText.body(
                  size: 13.5,
                  weight: widget.active ? FontWeight.w600 : FontWeight.w400,
                  color: widget.active
                      ? Colors.white
                      : (highlighted
                          ? VibeColors.goldBright
                          : VibeColors.textSecondaryDark),
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2.2,
                width: widget.active ? 34 : (_hovered ? 18 : 0),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [VibeColors.crimsonBright, VibeColors.goldBright],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class VibeMobileDrawer extends StatelessWidget {
  const VibeMobileDrawer({
    super.key,
    required this.store,
    required this.settings,
  });

  final SalonStore store;
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    void go(SalonRoute r) {
      Navigator.of(context).pop();
      store.navigateTo(r);
    }

    return Drawer(
      backgroundColor: VibeColors.obsidianSoft,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VibeLogo(
                brandName: settings.brandName,
                brandSubtitle: settings.brandSubtitle,
                scale: 0.85,
                onTap: () => go(SalonRoute.home),
              ),
              const SizedBox(height: 28),
              const Divider(color: VibeColors.goldHairline),
              const SizedBox(height: 12),
              _DrawerNavTile('Home', Icons.home_outlined, store.currentRoute == SalonRoute.home, () => go(SalonRoute.home)),
              _DrawerNavTile('About Us', Icons.info_outline_rounded, store.currentRoute == SalonRoute.about, () => go(SalonRoute.about)),
              _DrawerNavTile('Services', Icons.content_cut_rounded, store.currentRoute == SalonRoute.services, () => go(SalonRoute.services)),
              _DrawerNavTile('Gallery', Icons.photo_library_outlined, store.currentRoute == SalonRoute.gallery, () => go(SalonRoute.gallery)),
              _DrawerNavTile('Contact', Icons.phone_outlined, store.currentRoute == SalonRoute.contact, () => go(SalonRoute.contact)),
              const Spacer(),
              VibePrimaryButton(
                label: 'Book Appointment',
                fullWidth: true,
                onTap: () => go(SalonRoute.contact),
              ),
              const SizedBox(height: 14),
              InkWell(
                onTap: () => ExternalLinks.callPhone(settings.phonePrimary),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.phone, size: 16, color: VibeColors.gold),
                    const SizedBox(width: 8),
                    Text(
                      '${settings.phonePrimary}, ${settings.phoneSecondary}',
                      style: VibeText.body(size: 12.5, color: VibeColors.goldBright),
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

class _DrawerNavTile extends StatelessWidget {
  const _DrawerNavTile(this.title, this.icon, this.active, this.onTap);

  final String title;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      tileColor: active ? VibeColors.crimson.withValues(alpha: 0.18) : null,
      leading: Icon(
        icon,
        size: 20,
        color: active ? VibeColors.goldBright : VibeColors.textMutedDark,
      ),
      title: Text(
        title,
        style: VibeText.body(
          size: 15,
          weight: active ? FontWeight.w600 : FontWeight.w400,
          color: active ? Colors.white : VibeColors.textSecondaryDark,
        ),
      ),
    );
  }
}
