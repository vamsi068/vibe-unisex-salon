import 'package:flutter/foundation.dart';
import '../models/salon_models.dart';
import '../services/supabase_api_service.dart';

enum SalonRoute { home, about, services, gallery, contact }

class SalonStore extends ChangeNotifier {
  SalonStore({SupabaseApiService? api}) : _api = api ?? SupabaseApiService();

  final SupabaseApiService _api;

  SalonRoute _currentRoute = SalonRoute.home;
  SalonBootstrapData? _data;
  bool _isLoading = true;
  String? _errorMessage;
  bool _isSchemaMissing = false;

  // Dynamic server-filtered lists
  String? _selectedServiceCategory; // null shows default 8-card grid
  bool _isFilteringServices = false;
  List<SalonServiceItem> _filteredServices = const [];

  String? _selectedGalleryCategory; // null shows full 8-card gallery
  bool _isFilteringGallery = false;
  List<GalleryItem> _filteredGallery = const [];

  // Pre-selected service when navigating via "Book ->"
  SalonServiceItem? _preselectedBookingService;

  SalonRoute get currentRoute => _currentRoute;
  SalonBootstrapData? get data => _data;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isSchemaMissing => _isSchemaMissing;

  String? get selectedServiceCategory => _selectedServiceCategory;
  bool get isFilteringServices => _isFilteringServices;
  List<SalonServiceItem> get displayedServices {
    if (_selectedServiceCategory != null) return _filteredServices;
    final all = _data?.services ?? const [];
    final grid = all.where((s) => s.showOnServicesGrid).toList();
    return grid.isNotEmpty ? grid : all;
  }

  String? get selectedGalleryCategory => _selectedGalleryCategory;
  bool get isFilteringGallery => _isFilteringGallery;
  List<GalleryItem> get displayedGallery {
    if (_selectedGalleryCategory != null) return _filteredGallery;
    return _data?.galleryItems ?? const [];
  }

  SalonServiceItem? get preselectedBookingService => _preselectedBookingService;

  List<SalonServiceItem> get homeFeaturedServices {
    final list = (_data?.services ?? const [])
        .where((s) => s.isFeaturedHome)
        .toList()
      ..sort((a, b) => a.homeOrder.compareTo(b.homeOrder));
    return list;
  }

  List<GalleryItem> get homeGalleryItems {
    final list = (_data?.galleryItems ?? const [])
        .where((g) => g.showOnHome)
        .toList()
      ..sort((a, b) => a.homeOrder.compareTo(b.homeOrder));
    return list;
  }

  List<SalonFeature> featuresFor(String section) {
    return (_data?.features ?? const [])
        .where((f) => f.section == section)
        .toList();
  }

  Future<void> loadAll() async {
    _isLoading = true;
    _errorMessage = null;
    _isSchemaMissing = false;
    notifyListeners();

    try {
      final result = await _api.fetchAllData();
      _data = result;
      _filteredServices = result.services.where((s) => s.showOnServicesGrid).toList();
      _filteredGallery = result.galleryItems;
    } on SupabaseApiException catch (e) {
      _errorMessage = e.message;
      _isSchemaMissing = e.isSchemaMissing;
    } catch (e) {
      _errorMessage = 'Unable to connect to Supabase Data API: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void navigateTo(SalonRoute route, {SalonServiceItem? bookService}) {
    _currentRoute = route;
    if (bookService != null) {
      _preselectedBookingService = bookService;
    }
    notifyListeners();
  }

  void clearPreselectedBookingService() {
    _preselectedBookingService = null;
  }

  Future<void> selectServiceCategory(String? categorySlug) async {
    // Tapping the active filter again resets to the full signature grid
    final nextSlug =
        (_selectedServiceCategory == categorySlug) ? null : categorySlug;
    _selectedServiceCategory = nextSlug;
    _isFilteringServices = true;
    notifyListeners();

    try {
      _filteredServices = await _api.fetchServicesByCategory(nextSlug);
    } catch (_) {
      // Fallback to filtering already-loaded backend rows if offline momentarily
      final all = _data?.services ?? const [];
      _filteredServices = nextSlug == null
          ? all.where((s) => s.showOnServicesGrid).toList()
          : all.where((s) => s.categories.contains(nextSlug)).toList();
    } finally {
      _isFilteringServices = false;
      notifyListeners();
    }
  }

  Future<void> selectGalleryCategory(String? categorySlug) async {
    final nextSlug =
        (_selectedGalleryCategory == categorySlug) ? null : categorySlug;
    _selectedGalleryCategory = nextSlug;
    _isFilteringGallery = true;
    notifyListeners();

    try {
      _filteredGallery = await _api.fetchGalleryByCategory(nextSlug);
    } catch (_) {
      final all = _data?.galleryItems ?? const [];
      _filteredGallery = nextSlug == null
          ? all
          : all.where((g) => g.categorySlug == nextSlug).toList();
    } finally {
      _isFilteringGallery = false;
      notifyListeners();
    }
  }

  Future<void> submitAppointment(AppointmentRequest request) async {
    await _api.createAppointment(request);
  }
}
