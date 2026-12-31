import 'package:material_ui/material_ui.dart';
import '../theme/vibe_theme.dart';
import 'vibe_logo.dart';

/// Fallback interactive location map card for non-web targets (Windows/Mobile/Tests).
class SalonMapView extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onGetDirections,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFEEE8DF), Color(0xFFE4DCCF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                        color: VibeColors.crimson,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: VibeEmblemMark(size: 20),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: VibeText.body(
                              size: 13.5,
                              weight: FontWeight.w700,
                              color: VibeColors.textPrimaryLight,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$address (${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)})',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: VibeText.body(
                              size: 11.5,
                              color: VibeColors.textSecondaryLight,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Get Directions →',
                            style: VibeText.body(
                              size: 11.5,
                              weight: FontWeight.w600,
                              color: VibeColors.crimson,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
