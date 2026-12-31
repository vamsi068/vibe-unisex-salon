import 'package:material_ui/material_ui.dart';
import 'models/salon_models.dart';
import 'pages/about_page.dart';
import 'pages/contact_page.dart';
import 'pages/gallery_page.dart';
import 'pages/home_page.dart';
import 'pages/services_page.dart';
import 'state/salon_store.dart';
import 'theme/vibe_theme.dart';
import 'widgets/vibe_decorations.dart';
import 'widgets/vibe_footer.dart';
import 'widgets/vibe_logo.dart';
import 'widgets/vibe_navbar.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VibeSalonApp());
}

class VibeSalonApp extends StatefulWidget {
  const VibeSalonApp({super.key});

  @override
  State<VibeSalonApp> createState() => _VibeSalonAppState();
}

class _VibeSalonAppState extends State<VibeSalonApp> {
  late final SalonStore _store;

  @override
  void initState() {
    super.initState();
    _store = SalonStore()..loadAll();
  }

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VIBE — Unisex Family Saloon',
      debugShowCheckedModeBanner: false,
      theme: buildVibeTheme(),
      home: _SalonShell(store: _store),
    );
  }
}

class _SalonShell extends StatefulWidget {
  const _SalonShell({required this.store});
  final SalonStore store;

  @override
  State<_SalonShell> createState() => _SalonShellState();
}

class _SalonShellState extends State<_SalonShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();
  SalonRoute? _lastRoute;

  @override
  void initState() {
    super.initState();
    widget.store.addListener(_onStoreChanged);
  }

  void _onStoreChanged() {
    if (_lastRoute != widget.store.currentRoute) {
      _lastRoute = widget.store.currentRoute;
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
        );
      }
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.store.removeListener(_onStoreChanged);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;

    if (store.isLoading) {
      return const _VibeBrandSplash();
    }

    final data = store.data;
    if (data == null) {
      return _VibeRetryScreen(onRetry: store.loadAll);
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: VibeColors.obsidian,
      endDrawer: VibeMobileDrawer(store: store, settings: data.settings),
      body: Column(
        children: [
          VibeNavbar(
            store: store,
            settings: data.settings,
            onOpenDrawer: () => _scaffoldKey.currentState?.openEndDrawer(),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: KeyedSubtree(
                      key: ValueKey(store.currentRoute),
                      child: _buildCurrentPage(store, data),
                    ),
                  ),
                  VibeFooter(store: store, data: data),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentPage(SalonStore store, SalonBootstrapData data) {
    switch (store.currentRoute) {
      case SalonRoute.home:
        return HomePage(store: store, data: data);
      case SalonRoute.about:
        return AboutPage(store: store, data: data);
      case SalonRoute.services:
        return ServicesPage(store: store, data: data);
      case SalonRoute.gallery:
        return GalleryPage(store: store, data: data);
      case SalonRoute.contact:
        return ContactPage(store: store, data: data);
    }
  }
}

/// Clean luxury brand splash showing only the official VIBE logo and name.
class _VibeBrandSplash extends StatelessWidget {
  const _VibeBrandSplash();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VibeColors.obsidian,
      body: LuxuryDarkBackdrop(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const VibeEmblemMark(size: 86),
              const SizedBox(height: 18),
              Text(
                'VIBE',
                style: VibeText.serif(
                  size: 40,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 8,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'UNISEX FAMILY SALOON',
                style: VibeText.body(
                  size: 12,
                  weight: FontWeight.w600,
                  color: VibeColors.crimsonBright,
                  letterSpacing: 3.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VibeRetryScreen extends StatelessWidget {
  const _VibeRetryScreen({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VibeColors.obsidian,
      body: LuxuryDarkBackdrop(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Container(
              margin: const EdgeInsets.all(24),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 34),
              decoration: BoxDecoration(
                color: VibeColors.cardDark,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: VibeColors.goldBorder, width: 1.1),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const VibeEmblemMark(size: 68),
                  const SizedBox(height: 14),
                  Text(
                    'VIBE',
                    style: VibeText.serif(
                      size: 32,
                      weight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 6,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'UNISEX FAMILY SALOON',
                    style: VibeText.body(
                      size: 10.5,
                      weight: FontWeight.w600,
                      color: VibeColors.crimsonBright,
                      letterSpacing: 2.8,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Unable to reach the server right now. Please check your connection and try again.',
                    textAlign: TextAlign.center,
                    style: VibeText.body(
                      size: 13,
                      color: VibeColors.textSecondaryDark,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 22),
                  VibePrimaryButton(
                    label: 'Retry',
                    trailingIcon: Icons.refresh_rounded,
                    onTap: onRetry,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
