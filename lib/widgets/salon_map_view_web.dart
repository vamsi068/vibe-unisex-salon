import 'dart:ui_web' as ui_web;
import 'package:material_ui/material_ui.dart';
import 'package:web/web.dart' as web;

/// Real live interactive Google Maps embed pinned to exact lat/lng coordinates.
class SalonMapView extends StatefulWidget {
  const SalonMapView({
    super.key,
    required this.title,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.directionsUrl,
    required this.onGetDirections,
  });

  final String title;
  final String address;
  final double latitude;
  final double longitude;
  final String directionsUrl;
  final VoidCallback onGetDirections;

  @override
  State<SalonMapView> createState() => _SalonMapViewState();
}

class _SalonMapViewState extends State<SalonMapView> {
  static int _viewCounter = 0;
  late final String _viewType;

  @override
  void initState() {
    super.initState();
    _viewCounter++;
    _viewType = 'vibe-google-map-$_viewCounter';
    final lat = widget.latitude.toStringAsFixed(6);
    final lng = widget.longitude.toStringAsFixed(6);
    final embedUrl =
        'https://maps.google.com/maps?q=$lat,$lng&ll=$lat,$lng&hl=en&z=17&ie=UTF8&output=embed';

    ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
      final iframe = web.HTMLIFrameElement()
        ..src = embedUrl
        ..style.border = '0'
        ..style.width = '100%'
        ..style.height = '100%'
        ..allowFullscreen = true
        ..loading = 'lazy'
        ..referrerPolicy = 'no-referrer-when-downgrade';
      return iframe;
    });
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewType);
  }
}
