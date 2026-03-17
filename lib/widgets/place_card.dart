import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

/// Place/location card (e.g. "Public Park") shown in the feed
class PlaceCard extends StatelessWidget {
  final String category;
  final String title;
  final String description;
  final String? imageUrl;

  const PlaceCard({
    super.key,
    this.category = 'Public Park',
    this.title = 'Shady corner at Winstead Hill',
    this.description =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sed consequat amet massa laor...',
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 335,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray6, width: 3),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 231,
            width: double.infinity,
            color: AppColors.gray1,
            child: imageUrl != null
                ? Image.network(
                    imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _buildPlaceholder(),
                  )
                : _buildPlaceholder(),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(21, 11, 21, 21),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: GoogleFonts.patrickHand(
                    fontSize: 16,
                    color: AppColors.gray3,
                    letterSpacing: 0.32,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  title,
                  style: GoogleFonts.patrickHand(
                    fontSize: 22,
                    height: 28 / 22,
                    color: AppColors.gray6,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  description,
                  style: GoogleFonts.patrickHand(
                    fontSize: 16,
                    color: AppColors.gray3,
                    letterSpacing: 0.32,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          5,
          (i) => Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: AppColors.gray6.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
