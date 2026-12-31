class SalonSettings {
  const SalonSettings({
    required this.id,
    required this.brandName,
    required this.brandSubtitle,
    required this.tagline,
    required this.footerTagline,
    required this.phonePrimary,
    required this.phoneSecondary,
    required this.whatsappNumber,
    required this.email,
    required this.addressLine1,
    required this.addressLine2,
    required this.mapRoadLabel,
    required this.googleMapsUrl,
    required this.latitude,
    required this.longitude,
    required this.openingDays,
    required this.openingHoursStart,
    required this.openingHoursEnd,
    required this.openingHoursDisplay,
    required this.openingHoursShort,
    required this.rating,
    required this.ratingLabel,
    required this.clientsCountLabel,
    required this.establishedYear,
    required this.instagramHandle,
    required this.instagramUrl,
    required this.facebookUrl,
    required this.youtubeUrl,
    required this.homeHeroEyebrow,
    required this.homeHeroDesc,
    required this.servicesHeroDesc,
    required this.galleryHeroDesc,
    required this.aboutHeroDesc,
    required this.contactHeroDesc,
    required this.whyChooseHomeDesc,
    required this.storyParagraphs,
    required this.storyHighlights,
    required this.offerStripHeadline,
    required this.offerStripAccent,
    required this.offerStripSubtext,
    required this.heroImageUrl,
    required this.servicesHeroImageUrl,
    required this.aboutHeroImageUrl,
    required this.aboutStoryImage1,
    required this.aboutStoryImage2,
    required this.galleryHeroImage1,
    required this.galleryHeroImage2,
    required this.contactHeroImageUrl,
    required this.walkinCardImageUrl,
    required this.copyrightText,
  });

  final int id;
  final String brandName;
  final String brandSubtitle;
  final String tagline;
  final String footerTagline;
  final String phonePrimary;
  final String phoneSecondary;
  final String whatsappNumber;
  final String email;
  final String addressLine1;
  final String addressLine2;
  final String mapRoadLabel;
  final String googleMapsUrl;
  final double latitude;
  final double longitude;
  final String openingDays;

  String get directionsUrl =>
      'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude';
  final String openingHoursStart;
  final String openingHoursEnd;
  final String openingHoursDisplay;
  final String openingHoursShort;
  final double rating;
  final String ratingLabel;
  final String clientsCountLabel;
  final int establishedYear;
  final String instagramHandle;
  final String instagramUrl;
  final String facebookUrl;
  final String youtubeUrl;
  final String homeHeroEyebrow;
  final String homeHeroDesc;
  final String servicesHeroDesc;
  final String galleryHeroDesc;
  final String aboutHeroDesc;
  final String contactHeroDesc;
  final String whyChooseHomeDesc;
  final List<String> storyParagraphs;
  final List<String> storyHighlights;
  final String offerStripHeadline;
  final String offerStripAccent;
  final String offerStripSubtext;
  final String heroImageUrl;
  final String servicesHeroImageUrl;
  final String aboutHeroImageUrl;
  final String aboutStoryImage1;
  final String aboutStoryImage2;
  final String galleryHeroImage1;
  final String galleryHeroImage2;
  final String contactHeroImageUrl;
  final String walkinCardImageUrl;
  final String copyrightText;

  factory SalonSettings.fromJson(Map<String, dynamic> json) {
    return SalonSettings(
      id: (json['id'] as num).toInt(),
      brandName: (json['brand_name'] ?? '').toString(),
      brandSubtitle: (json['brand_subtitle'] ?? '').toString(),
      tagline: (json['tagline'] ?? '').toString(),
      footerTagline: (json['footer_tagline'] ?? '').toString(),
      phonePrimary: (json['phone_primary'] ?? '').toString(),
      phoneSecondary: (json['phone_secondary'] ?? '').toString(),
      whatsappNumber: (json['whatsapp_number'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      addressLine1: (json['address_line1'] ?? '').toString(),
      addressLine2: (json['address_line2'] ?? '').toString(),
      mapRoadLabel: (json['map_road_label'] ?? '').toString(),
      googleMapsUrl: (json['google_maps_url'] ?? '').toString(),
      latitude: (json['latitude'] as num?)?.toDouble() ?? 16.499134,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 80.669616,
      openingDays: (json['opening_days'] ?? '').toString(),
      openingHoursStart: (json['opening_hours_start'] ?? '').toString(),
      openingHoursEnd: (json['opening_hours_end'] ?? '').toString(),
      openingHoursDisplay: (json['opening_hours_display'] ?? '').toString(),
      openingHoursShort: (json['opening_hours_short'] ?? '').toString(),
      rating: (json['rating'] as num?)?.toDouble() ?? 4.9,
      ratingLabel: (json['rating_label'] ?? '').toString(),
      clientsCountLabel: (json['clients_count_label'] ?? '').toString(),
      establishedYear: (json['established_year'] as num?)?.toInt() ?? 2020,
      instagramHandle: (json['instagram_handle'] ?? '').toString(),
      instagramUrl: (json['instagram_url'] ?? '').toString(),
      facebookUrl: (json['facebook_url'] ?? '').toString(),
      youtubeUrl: (json['youtube_url'] ?? '').toString(),
      homeHeroEyebrow: (json['home_hero_eyebrow'] ?? '').toString(),
      homeHeroDesc: (json['home_hero_desc'] ?? '').toString(),
      servicesHeroDesc: (json['services_hero_desc'] ?? '').toString(),
      galleryHeroDesc: (json['gallery_hero_desc'] ?? '').toString(),
      aboutHeroDesc: (json['about_hero_desc'] ?? '').toString(),
      contactHeroDesc: (json['contact_hero_desc'] ?? '').toString(),
      whyChooseHomeDesc: (json['why_choose_home_desc'] ?? '').toString(),
      storyParagraphs: (json['story_paragraphs'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      storyHighlights: (json['story_highlights'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      offerStripHeadline: (json['offer_strip_headline'] ?? '').toString(),
      offerStripAccent: (json['offer_strip_accent'] ?? '').toString(),
      offerStripSubtext: (json['offer_strip_subtext'] ?? '').toString(),
      heroImageUrl: (json['hero_image_url'] ?? '').toString(),
      servicesHeroImageUrl: (json['services_hero_image_url'] ?? '').toString(),
      aboutHeroImageUrl: (json['about_hero_image_url'] ?? '').toString(),
      aboutStoryImage1: (json['about_story_image_1'] ?? '').toString(),
      aboutStoryImage2: (json['about_story_image_2'] ?? '').toString(),
      galleryHeroImage1: (json['gallery_hero_image_1'] ?? '').toString(),
      galleryHeroImage2: (json['gallery_hero_image_2'] ?? '').toString(),
      contactHeroImageUrl: (json['contact_hero_image_url'] ?? '').toString(),
      walkinCardImageUrl: (json['walkin_card_image_url'] ?? '').toString(),
      copyrightText: (json['copyright_text'] ?? '').toString(),
    );
  }
}

class SalonStat {
  const SalonStat({
    required this.id,
    required this.slug,
    required this.value,
    required this.label,
    required this.shortLabel,
    required this.iconKey,
    required this.showStar,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String value;
  final String label;
  final String shortLabel;
  final String iconKey;
  final bool showStar;
  final int displayOrder;

  factory SalonStat.fromJson(Map<String, dynamic> json) => SalonStat(
        id: (json['id'] as num).toInt(),
        slug: (json['slug'] ?? '').toString(),
        value: (json['value'] ?? '').toString(),
        label: (json['label'] ?? '').toString(),
        shortLabel: (json['short_label'] ?? json['label'] ?? '').toString(),
        iconKey: (json['icon_key'] ?? '').toString(),
        showStar: json['show_star'] == true,
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class SalonFeature {
  const SalonFeature({
    required this.id,
    required this.slug,
    required this.section,
    required this.title,
    required this.subtitle,
    required this.iconKey,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String section;
  final String title;
  final String subtitle;
  final String iconKey;
  final int displayOrder;

  factory SalonFeature.fromJson(Map<String, dynamic> json) => SalonFeature(
        id: (json['id'] as num).toInt(),
        slug: (json['slug'] ?? '').toString(),
        section: (json['section'] ?? '').toString(),
        title: (json['title'] ?? '').toString(),
        subtitle: (json['subtitle'] ?? '').toString(),
        iconKey: (json['icon_key'] ?? '').toString(),
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class SalonOffer {
  const SalonOffer({
    required this.id,
    required this.slug,
    required this.title,
    required this.subtitle,
    required this.iconKey,
    required this.discountPercent,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String title;
  final String subtitle;
  final String iconKey;
  final int? discountPercent;
  final int displayOrder;

  factory SalonOffer.fromJson(Map<String, dynamic> json) => SalonOffer(
        id: (json['id'] as num).toInt(),
        slug: (json['slug'] ?? '').toString(),
        title: (json['title'] ?? '').toString(),
        subtitle: (json['subtitle'] ?? '').toString(),
        iconKey: (json['icon_key'] ?? '').toString(),
        discountPercent: (json['discount_percent'] as num?)?.toInt(),
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class CategoryTab {
  const CategoryTab({
    required this.id,
    required this.slug,
    required this.name,
    required this.iconKey,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String name;
  final String iconKey;
  final int displayOrder;

  factory CategoryTab.fromJson(Map<String, dynamic> json) => CategoryTab(
        id: (json['id'] as num).toInt(),
        slug: (json['slug'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        iconKey: (json['icon_key'] ?? '').toString(),
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class SalonServiceItem {
  const SalonServiceItem({
    required this.id,
    required this.slug,
    required this.name,
    required this.homeName,
    required this.shortDescription,
    required this.homeDescription,
    required this.price,
    required this.homePrice,
    required this.priceSuffix,
    required this.imageUrl,
    required this.iconKey,
    required this.categories,
    required this.isFeaturedHome,
    required this.homeOrder,
    required this.showOnServicesGrid,
    required this.isMostLoved,
    required this.badgeText,
    required this.showImageIcon,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String name;
  final String homeName;
  final String shortDescription;
  final String homeDescription;
  final double price;
  final double homePrice;
  final String priceSuffix;
  final String imageUrl;
  final String iconKey;
  final List<String> categories;
  final bool isFeaturedHome;
  final int homeOrder;
  final bool showOnServicesGrid;
  final bool isMostLoved;
  final String? badgeText;
  final bool showImageIcon;
  final int displayOrder;

  String get formattedPrice => _formatInr(price);
  String get formattedHomePrice => _formatInr(homePrice);

  static String _formatInr(double value) {
    final intVal = value.round();
    final str = intVal.toString();
    if (str.length <= 3) return '₹$str';
    final lastThree = str.substring(str.length - 3);
    final rest = str.substring(0, str.length - 3);
    final buffer = StringBuffer();
    for (var i = 0; i < rest.length; i++) {
      if (i > 0 && (rest.length - i) % 2 == 0) {
        buffer.write(',');
      }
      buffer.write(rest[i]);
    }
    return '₹$buffer,$lastThree';
  }

  factory SalonServiceItem.fromJson(Map<String, dynamic> json) {
    final rawPrice = (json['price'] as num?)?.toDouble() ?? 0;
    final rawHomePrice = (json['home_price'] as num?)?.toDouble() ?? rawPrice;
    return SalonServiceItem(
      id: (json['id'] as num).toInt(),
      slug: (json['slug'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      homeName: (json['home_name'] ?? json['name'] ?? '').toString(),
      shortDescription: (json['short_description'] ?? '').toString(),
      homeDescription:
          (json['home_description'] ?? json['short_description'] ?? '')
              .toString(),
      price: rawPrice,
      homePrice: rawHomePrice,
      priceSuffix: (json['price_suffix'] ?? 'onwards').toString(),
      imageUrl: (json['image_url'] ?? '').toString(),
      iconKey: (json['icon_key'] ?? 'scissors').toString(),
      categories: (json['categories'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      isFeaturedHome: json['is_featured_home'] == true,
      homeOrder: (json['home_order'] as num?)?.toInt() ?? 99,
      showOnServicesGrid: json['show_on_services_grid'] != false,
      isMostLoved: json['is_most_loved'] == true,
      badgeText: json['badge_text']?.toString(),
      showImageIcon: json['show_image_icon'] == true,
      displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
    );
  }
}

class GalleryItem {
  const GalleryItem({
    required this.id,
    required this.slug,
    required this.title,
    required this.categorySlug,
    required this.categoryLabel,
    required this.imageUrl,
    required this.description,
    required this.showOnHome,
    required this.homeOrder,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String title;
  final String categorySlug;
  final String categoryLabel;
  final String imageUrl;
  final String description;
  final bool showOnHome;
  final int homeOrder;
  final int displayOrder;

  factory GalleryItem.fromJson(Map<String, dynamic> json) => GalleryItem(
        id: (json['id'] as num).toInt(),
        slug: (json['slug'] ?? '').toString(),
        title: (json['title'] ?? '').toString(),
        categorySlug: (json['category_slug'] ?? '').toString(),
        categoryLabel: (json['category_label'] ?? '').toString(),
        imageUrl: (json['image_url'] ?? '').toString(),
        description: (json['description'] ?? '').toString(),
        showOnHome: json['show_on_home'] == true,
        homeOrder: (json['home_order'] as num?)?.toInt() ?? 99,
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class InstagramPost {
  const InstagramPost({
    required this.id,
    required this.slug,
    required this.imageUrl,
    required this.caption,
    required this.postUrl,
    required this.mediaType,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String imageUrl;
  final String caption;
  final String postUrl;
  final String mediaType;
  final int displayOrder;

  factory InstagramPost.fromJson(Map<String, dynamic> json) => InstagramPost(
        id: (json['id'] as num).toInt(),
        slug: (json['slug'] ?? '').toString(),
        imageUrl: (json['image_url'] ?? '').toString(),
        caption: (json['caption'] ?? '').toString(),
        postUrl: (json['post_url'] ?? '').toString(),
        mediaType: (json['media_type'] ?? 'image').toString(),
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class Stylist {
  const Stylist({
    required this.id,
    required this.slug,
    required this.name,
    required this.role,
    required this.specialtyIcon,
    required this.imageUrl,
    required this.instagramUrl,
    required this.experienceYears,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String name;
  final String role;
  final String specialtyIcon;
  final String imageUrl;
  final String instagramUrl;
  final int experienceYears;
  final int displayOrder;

  factory Stylist.fromJson(Map<String, dynamic> json) => Stylist(
        id: (json['id'] as num).toInt(),
        slug: (json['slug'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        role: (json['role'] ?? '').toString(),
        specialtyIcon: (json['specialty_icon'] ?? 'scissors').toString(),
        imageUrl: (json['image_url'] ?? '').toString(),
        instagramUrl: (json['instagram_url'] ?? '').toString(),
        experienceYears: (json['experience_years'] as num?)?.toInt() ?? 5,
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class Testimonial {
  const Testimonial({
    required this.id,
    required this.slug,
    required this.clientName,
    required this.clientRole,
    required this.quote,
    required this.rating,
    required this.avatarUrl,
    required this.displayOrder,
  });

  final int id;
  final String slug;
  final String clientName;
  final String clientRole;
  final String quote;
  final int rating;
  final String avatarUrl;
  final int displayOrder;

  factory Testimonial.fromJson(Map<String, dynamic> json) => Testimonial(
        id: (json['id'] as num).toInt(),
        slug: (json['slug'] ?? '').toString(),
        clientName: (json['client_name'] ?? '').toString(),
        clientRole: (json['client_role'] ?? '').toString(),
        quote: (json['quote'] ?? '').toString(),
        rating: (json['rating'] as num?)?.toInt() ?? 5,
        avatarUrl: (json['avatar_url'] ?? '').toString(),
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class TimeSlot {
  const TimeSlot({
    required this.id,
    required this.slotLabel,
    required this.displayOrder,
  });

  final int id;
  final String slotLabel;
  final int displayOrder;

  factory TimeSlot.fromJson(Map<String, dynamic> json) => TimeSlot(
        id: (json['id'] as num).toInt(),
        slotLabel: (json['slot_label'] ?? '').toString(),
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class AppointmentRequest {
  const AppointmentRequest({
    required this.customerName,
    required this.phoneNumber,
    required this.serviceId,
    required this.serviceName,
    required this.preferredDate,
    required this.preferredTime,
    required this.bookingSource,
    this.notes = '',
  });

  final String customerName;
  final String phoneNumber;
  final int? serviceId;
  final String serviceName;
  final DateTime preferredDate;
  final String preferredTime;
  final String notes;
  final String bookingSource;

  String get formattedIsoDate {
    final y = preferredDate.year.toString().padLeft(4, '0');
    final m = preferredDate.month.toString().padLeft(2, '0');
    final d = preferredDate.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  String get formattedDisplayDate {
    final d = preferredDate.day.toString().padLeft(2, '0');
    final m = preferredDate.month.toString().padLeft(2, '0');
    final y = preferredDate.year.toString();
    return '$d / $m / $y';
  }

  Map<String, dynamic> toJson() => {
        'customer_name': customerName.trim(),
        'phone_number': phoneNumber.trim(),
        if (serviceId != null) 'service_id': serviceId,
        'service_name': serviceName.trim(),
        'preferred_date': formattedIsoDate,
        'preferred_time': preferredTime.trim(),
        'notes': notes.trim(),
        'booking_source': bookingSource,
        'status': 'pending',
      };
}

class SalonBootstrapData {
  const SalonBootstrapData({
    required this.settings,
    required this.stats,
    required this.features,
    required this.offers,
    required this.serviceCategories,
    required this.services,
    required this.galleryCategories,
    required this.galleryItems,
    required this.instagramPosts,
    required this.stylists,
    required this.testimonials,
    required this.timeSlots,
  });

  final SalonSettings settings;
  final List<SalonStat> stats;
  final List<SalonFeature> features;
  final List<SalonOffer> offers;
  final List<CategoryTab> serviceCategories;
  final List<SalonServiceItem> services;
  final List<CategoryTab> galleryCategories;
  final List<GalleryItem> galleryItems;
  final List<InstagramPost> instagramPosts;
  final List<Stylist> stylists;
  final List<Testimonial> testimonials;
  final List<TimeSlot> timeSlots;
}
