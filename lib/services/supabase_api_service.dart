import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/supabase_config.dart';
import '../models/salon_models.dart';

class SupabaseApiException implements Exception {
  const SupabaseApiException(
    this.message, {
    this.statusCode,
    this.code,
    this.isSchemaMissing = false,
  });

  final String message;
  final int? statusCode;
  final String? code;
  final bool isSchemaMissing;

  @override
  String toString() => message;
}

class SupabaseApiService {
  SupabaseApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Uri _buildUri(String table, [Map<String, String>? query]) {
    final base = SupabaseConfig.restBaseUrl.endsWith('/')
        ? SupabaseConfig.restBaseUrl.substring(
            0,
            SupabaseConfig.restBaseUrl.length - 1,
          )
        : SupabaseConfig.restBaseUrl;
    return Uri.parse('$base/$table').replace(queryParameters: query);
  }

  Future<List<Map<String, dynamic>>> _getList(
    String table,
    Map<String, String> query,
  ) async {
    final uri = _buildUri(table, query);
    final response = await _client.get(uri, headers: SupabaseConfig.headers);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final decoded = jsonDecode(response.body);
      if (decoded is List) {
        return decoded.cast<Map<String, dynamic>>();
      }
      return const [];
    }

    String msg = 'Supabase error (${response.statusCode}) on $table';
    String? code;
    try {
      final err = jsonDecode(response.body);
      if (err is Map<String, dynamic>) {
        msg = (err['message'] ?? err['hint'] ?? msg).toString();
        code = err['code']?.toString();
      }
    } catch (_) {}

    final missingTable = response.statusCode == 404 ||
        code == 'PGRST205' ||
        code == '42P01' ||
        msg.toLowerCase().contains('could not find the table');

    throw SupabaseApiException(
      msg,
      statusCode: response.statusCode,
      code: code,
      isSchemaMissing: missingTable,
    );
  }

  Future<SalonBootstrapData> fetchAllData() async {
    final results = await Future.wait<List<Map<String, dynamic>>>([
      _getList('salon_settings', {'select': '*', 'slug': 'eq.primary', 'limit': '1'}),
      _getList('salon_stats', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('salon_features', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('offers', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('service_categories', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('services', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('gallery_categories', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('gallery_items', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('instagram_posts', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('stylists', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('testimonials', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
      _getList('time_slots', {'select': '*', 'is_active': 'eq.true', 'order': 'display_order.asc'}),
    ]);

    if (results[0].isEmpty) {
      throw const SupabaseApiException(
        'No salon_settings row found in Supabase. Please run supabase/schema.sql in your Supabase SQL Editor.',
        isSchemaMissing: true,
      );
    }

    return SalonBootstrapData(
      settings: SalonSettings.fromJson(results[0].first),
      stats: results[1].map(SalonStat.fromJson).toList(),
      features: results[2].map(SalonFeature.fromJson).toList(),
      offers: results[3].map(SalonOffer.fromJson).toList(),
      serviceCategories: results[4].map(CategoryTab.fromJson).toList(),
      services: results[5].map(SalonServiceItem.fromJson).toList(),
      galleryCategories: results[6].map(CategoryTab.fromJson).toList(),
      galleryItems: results[7].map(GalleryItem.fromJson).toList(),
      instagramPosts: results[8].map(InstagramPost.fromJson).toList(),
      stylists: results[9].map(Stylist.fromJson).toList(),
      testimonials: results[10].map(Testimonial.fromJson).toList(),
      timeSlots: results[11].map(TimeSlot.fromJson).toList(),
    );
  }

  /// Queries Supabase directly using Postgres array contains (`cs.{slug}`)
  Future<List<SalonServiceItem>> fetchServicesByCategory(String? categorySlug) async {
    final query = <String, String>{
      'select': '*',
      'is_active': 'eq.true',
      'order': 'display_order.asc',
    };
    if (categorySlug != null && categorySlug.isNotEmpty) {
      query['categories'] = 'cs.{$categorySlug}';
    } else {
      query['show_on_services_grid'] = 'eq.true';
    }
    final rows = await _getList('services', query);
    return rows.map(SalonServiceItem.fromJson).toList();
  }

  /// Queries Supabase directly for gallery items filtered by category
  Future<List<GalleryItem>> fetchGalleryByCategory(String? categorySlug) async {
    final query = <String, String>{
      'select': '*',
      'is_active': 'eq.true',
      'order': 'display_order.asc',
    };
    if (categorySlug != null && categorySlug.isNotEmpty) {
      query['category_slug'] = 'eq.$categorySlug';
    }
    final rows = await _getList('gallery_items', query);
    return rows.map(GalleryItem.fromJson).toList();
  }

  /// Inserts a new customer appointment into `public.appointments`.
  /// Uses `Prefer: return=minimal` so public users only need INSERT privilege
  /// without exposing SELECT access to other customers' PII.
  Future<void> createAppointment(AppointmentRequest request) async {
    final uri = _buildUri('appointments');
    final headers = <String, String>{
      ...SupabaseConfig.headers,
      'Prefer': 'return=minimal',
    };

    final response = await _client.post(
      uri,
      headers: headers,
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return;
    }

    String msg = 'Could not save appointment (${response.statusCode})';
    try {
      final err = jsonDecode(response.body);
      if (err is Map<String, dynamic>) {
        msg = (err['message'] ?? err['details'] ?? msg).toString();
      }
    } catch (_) {}
    throw SupabaseApiException(msg, statusCode: response.statusCode);
  }
}
