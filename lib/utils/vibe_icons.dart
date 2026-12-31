import 'package:material_ui/material_ui.dart';

IconData vibeIconForKey(String key) {
  switch (key.toLowerCase().trim()) {
    case 'scissors':
    case 'comb':
      return Icons.content_cut_rounded;
    case 'beard':
    case 'men':
      return Icons.face_retouching_natural_rounded;
    case 'women':
      return Icons.face_3_rounded;
    case 'lotus':
    case 'spa':
      return Icons.spa_outlined;
    case 'droplet':
      return Icons.water_drop_outlined;
    case 'crown':
    case 'bridal':
      return Icons.workspace_premium_outlined;
    case 'brush':
      return Icons.brush_outlined;
    case 'sparkle':
      return Icons.auto_awesome_outlined;
    case 'gift':
      return Icons.card_giftcard_rounded;
    case 'heart':
      return Icons.favorite_rounded;
    case 'diamond':
      return Icons.diamond_outlined;
    case 'shield':
      return Icons.verified_user_outlined;
    case 'family':
    case 'groups':
      return Icons.groups_rounded;
    case 'star':
      return Icons.star_rounded;
    case 'check':
      return Icons.check_circle_outline_rounded;
    default:
      return Icons.auto_awesome_rounded;
  }
}
