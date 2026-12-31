import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vibe_unisex_salon/models/salon_models.dart';
import 'package:vibe_unisex_salon/pages/about_page.dart';
import 'package:vibe_unisex_salon/pages/contact_page.dart';
import 'package:vibe_unisex_salon/pages/gallery_page.dart';
import 'package:vibe_unisex_salon/pages/home_page.dart';
import 'package:vibe_unisex_salon/pages/services_page.dart';
import 'package:vibe_unisex_salon/services/supabase_api_service.dart';
import 'package:vibe_unisex_salon/state/salon_store.dart';
import 'package:vibe_unisex_salon/theme/vibe_theme.dart';
import 'package:vibe_unisex_salon/widgets/vibe_footer.dart';
import 'package:vibe_unisex_salon/widgets/vibe_navbar.dart';

class _FakeApi extends SupabaseApiService {
  _FakeApi(this.bootstrap);
  final SalonBootstrapData bootstrap;

  @override
  Future<SalonBootstrapData> fetchAllData() async => bootstrap;
}

SalonBootstrapData _sampleData() {
  return SalonBootstrapData(
    settings: const SalonSettings(
      id: 1,
      brandName: 'VIBE',
      brandSubtitle: 'UNISEX FAMILY SALOON',
      tagline: 'Look Good. Feel Great. Be You.',
      footerTagline: 'Look Good. Feel Vibe.',
      phonePrimary: '8282824677',
      phoneSecondary: '9010664445',
      whatsappNumber: '918282824677',
      email: 'vibeunisexsaloon@gmail.com',
      addressLine1: 'VIBE Unisex Family Salon',
      addressLine2:
          'a-21-3, Door no :- 59, High School Rd, Patamata, Auto Nagar, Vijayawada, Andhra Pradesh 520007',
      mapRoadLabel: 'High School Rd, Patamata',
      googleMapsUrl: 'https://maps.app.goo.gl/eJ1bonrMkMqu81b97',
      latitude: 16.499134,
      longitude: 80.669616,
      openingDays: 'Monday – Sunday',
      openingHoursStart: '10:00 AM',
      openingHoursEnd: '9:00 PM',
      openingHoursDisplay: 'Open All Days: 10 AM – 9 PM',
      openingHoursShort: 'Mon – Sun : 10 AM – 9 PM',
      rating: 4.9,
      ratingLabel: 'Rated by our happy clients',
      clientsCountLabel: '5000+',
      establishedYear: 2020,
      instagramHandle: '@vibe.unisexfamilysaloon',
      instagramUrl: 'https://instagram.com',
      facebookUrl: 'https://facebook.com',
      youtubeUrl: 'https://youtube.com',
      homeHeroEyebrow: 'WELCOME TO VIBE',
      homeHeroDesc: 'Premium Hair, Skin & Style services.',
      servicesHeroDesc: 'Premium grooming, styling & care.',
      galleryHeroDesc: 'Step inside VIBE.',
      aboutHeroDesc: 'Welcome to VIBE Unisex Family Saloon.',
      contactHeroDesc: 'Ready for a fresh look?',
      whyChooseHomeDesc: 'At VIBE, we blend expert craftsmanship.',
      storyParagraphs: ['Story paragraph 1', 'Story paragraph 2'],
      storyHighlights: ['Trendy & Classic Styles', 'Hygienic Space'],
      offerStripHeadline: 'Walk in dull, walk out',
      offerStripAccent: 'stunning.',
      offerStripSubtext: 'Flat 20% OFF on your first visit.',
      heroImageUrl: '',
      servicesHeroImageUrl: '',
      aboutHeroImageUrl: '',
      aboutStoryImage1: '',
      aboutStoryImage2: '',
      galleryHeroImage1: '',
      galleryHeroImage2: '',
      contactHeroImageUrl: '',
      walkinCardImageUrl: '',
      copyrightText: '© 2025 VIBE Unisex Family Salon.',
    ),
    stats: const [
      SalonStat(id: 1, slug: 'c', value: '5000+', label: 'Happy Clients', shortLabel: 'Happy Clients', iconKey: 'groups', showStar: false, displayOrder: 1),
      SalonStat(id: 2, slug: 'r', value: '4.9', label: 'Google Rating', shortLabel: 'Google Rating', iconKey: 'star', showStar: true, displayOrder: 2),
    ],
    features: const [
      SalonFeature(id: 1, slug: 'f1', section: 'why_choose_home', title: 'Expert Stylists', subtitle: 'Trained pros', iconKey: 'scissors', displayOrder: 1),
      SalonFeature(id: 2, slug: 'f2', section: 'why_choose_about', title: 'Expert Stylists', subtitle: 'Highly skilled', iconKey: 'scissors', displayOrder: 1),
      SalonFeature(id: 3, slug: 'f3', section: 'services_trust', title: 'Premium Products', subtitle: 'Salon grade', iconKey: 'check', displayOrder: 1),
    ],
    offers: const [
      SalonOffer(id: 1, slug: 'o1', title: 'GRAND OFFERS', subtitle: 'Flat 20% OFF', iconKey: 'gift', discountPercent: 20, displayOrder: 1),
      SalonOffer(id: 2, slug: 'o2', title: 'HAIRCUT', subtitle: 'Starting ₹199', iconKey: 'scissors', discountPercent: null, displayOrder: 2),
    ],
    serviceCategories: const [
      CategoryTab(id: 1, slug: 'men', name: 'Men', iconKey: 'men', displayOrder: 1),
      CategoryTab(id: 2, slug: 'women', name: 'Women', iconKey: 'women', displayOrder: 2),
    ],
    services: const [
      SalonServiceItem(
        id: 1,
        slug: 'haircut',
        name: 'Haircut',
        homeName: 'Haircut',
        shortDescription: 'Trendy cuts',
        homeDescription: 'Stylish cuts',
        price: 299,
        homePrice: 199,
        priceSuffix: 'onwards',
        imageUrl: '',
        iconKey: 'scissors',
        categories: ['men'],
        isFeaturedHome: true,
        homeOrder: 1,
        showOnServicesGrid: true,
        isMostLoved: false,
        badgeText: null,
        showImageIcon: true,
        displayOrder: 1,
      ),
      SalonServiceItem(
        id: 2,
        slug: 'bridal',
        name: 'Bridal Makeup',
        homeName: 'Bridal',
        shortDescription: 'HD Bridal look',
        homeDescription: 'Bridal packages',
        price: 9999,
        homePrice: 4999,
        priceSuffix: 'onwards',
        imageUrl: '',
        iconKey: 'crown',
        categories: ['bridal'],
        isFeaturedHome: true,
        homeOrder: 2,
        showOnServicesGrid: true,
        isMostLoved: true,
        badgeText: 'MOST LOVED',
        showImageIcon: false,
        displayOrder: 2,
      ),
    ],
    galleryCategories: const [
      CategoryTab(id: 1, slug: 'salon', name: 'Salon', iconKey: 'scissors', displayOrder: 1),
    ],
    galleryItems: const [
      GalleryItem(
        id: 1,
        slug: 'g1',
        title: 'Luxury Salon Interior',
        categorySlug: 'salon',
        categoryLabel: 'SALON',
        imageUrl: '',
        description: 'Black marble lounge',
        showOnHome: true,
        homeOrder: 1,
        displayOrder: 1,
      ),
    ],
    instagramPosts: const [
      InstagramPost(id: 1, slug: 'ig1', imageUrl: '', caption: 'VIBE', postUrl: 'https://instagram.com', mediaType: 'image', displayOrder: 1),
    ],
    stylists: const [
      Stylist(id: 1, slug: 's1', name: 'Rahul Sharma', role: 'Master Stylist', specialtyIcon: 'scissors', imageUrl: '', instagramUrl: 'https://instagram.com', experienceYears: 10, displayOrder: 1),
    ],
    testimonials: const [
      Testimonial(id: 1, slug: 't1', clientName: 'Rahul Sharma', clientRole: 'Regular Client', quote: 'Best salon experience!', rating: 5, avatarUrl: '', displayOrder: 1),
    ],
    timeSlots: const [
      TimeSlot(id: 1, slotLabel: '10:00 AM', displayOrder: 1),
    ],
  );
}

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;

  test('SalonServiceItem formats INR pricing correctly', () {
    final item = SalonServiceItem.fromJson({
      'id': 1,
      'slug': 'bridal-makeup',
      'name': 'Bridal Makeup',
      'short_description': 'HD Bridal look',
      'price': 9999,
      'home_price': 4999,
      'image_url': '',
      'icon_key': 'crown',
      'categories': ['bridal'],
    });
    expect(item.formattedPrice, '₹9,999');
    expect(item.formattedHomePrice, '₹4,999');
  });

  test('AppointmentRequest serializes payload for Supabase REST API', () {
    final req = AppointmentRequest(
      customerName: 'Rahul Sharma',
      phoneNumber: '8282824677',
      serviceId: 1,
      serviceName: 'Haircut',
      preferredDate: DateTime(2026, 12, 31),
      preferredTime: '11:00 AM',
      bookingSource: 'contact_page',
      notes: 'Fade cut',
    );
    final json = req.toJson();
    expect(json['customer_name'], 'Rahul Sharma');
    expect(json['preferred_date'], '2026-12-31');
    expect(json['status'], 'pending');
  });

  Future<void> pumpRoute(
    WidgetTester tester,
    SalonRoute route,
    Size viewport,
  ) async {
    tester.view.physicalSize = viewport;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final data = _sampleData();
    final store = SalonStore(api: _FakeApi(data));
    await store.loadAll();
    store.navigateTo(route);

    Widget page;
    switch (route) {
      case SalonRoute.home:
        page = HomePage(store: store, data: data);
      case SalonRoute.services:
        page = ServicesPage(store: store, data: data);
      case SalonRoute.gallery:
        page = GalleryPage(store: store, data: data);
      case SalonRoute.about:
        page = AboutPage(store: store, data: data);
      case SalonRoute.contact:
        page = ContactPage(store: store, data: data);
    }

    await tester.pumpWidget(
      MaterialApp(
        theme: buildVibeTheme(),
        home: Scaffold(
          body: Column(
            children: [
              VibeNavbar(store: store, settings: data.settings, onOpenDrawer: () {}),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      page,
                      VibeFooter(store: store, data: data),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
  }

  for (final route in SalonRoute.values) {
    testWidgets('Renders ${route.name} page cleanly on desktop & mobile', (tester) async {
      await pumpRoute(tester, route, const Size(1440, 900));
      await pumpRoute(tester, route, const Size(390, 844));
    });
  }
}
