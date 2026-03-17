import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class EngagementCard extends StatelessWidget {
  final String engagementContent;
  final String title;
  final String companyName;
  final String category;
  final String description;
  final String? imageUrl;

  const EngagementCard({
    super.key,
    this.engagementContent = 'IMAGE/ENGAGEMENT CONTENT',
    this.title = 'LOREM IPSUM LOREM',
    this.companyName = 'COMPANY CODENAME',
    this.category = 'Healthcare',
    this.description =
        'Brief description of company and mission in very short format, elevator pitch.',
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
          _ImageSection(
            content: engagementContent,
            title: title,
            imageUrl: imageUrl,
          ),
          _CompanySection(
            companyName: companyName,
            category: category,
            description: description,
          ),
        ],
      ),
    );
  }
}

class _ImageSection extends StatelessWidget {
  final String content;
  final String title;
  final String? imageUrl;

  const _ImageSection({
    required this.content,
    required this.title,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 231,
      width: double.infinity,
      color: AppColors.gray3,
      child: Stack(
        children: [
          if (imageUrl != null)
            Positioned.fill(
              child: Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const _PlaceholderContent(),
              ),
            )
          else
            const _PlaceholderContent(),
          Positioned(
            left: 21,
            top: 53,
            right: 21,
            child: Text(
              content,
              style: GoogleFonts.patrickHand(
                fontSize: 28,
                height: 1.2,
                color: AppColors.gray6,
              ),
            ),
          ),
          Positioned(
            left: 21,
            right: 21,
            bottom: 11,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.patrickHand(
                      fontSize: 28,
                      height: 1.2,
                      color: AppColors.gray6,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(19.5),
                    border: Border.all(color: AppColors.black),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        offset: const Offset(0, 4),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.chat_bubble_outline,
                    size: 16,
                    color: AppColors.gray6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderContent extends StatelessWidget {
  const _PlaceholderContent();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        Icons.image_outlined,
        size: 48,
        color: AppColors.gray6.withOpacity(0.5),
      ),
    );
  }
}

class _CompanySection extends StatelessWidget {
  final String companyName;
  final String category;
  final String description;

  const _CompanySection({
    required this.companyName,
    required this.category,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(21, 0, 21, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.black, width: 2),
                ),
                child: Icon(
                  Icons.business,
                  size: 24,
                  color: AppColors.gray6,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  companyName,
                  style: GoogleFonts.patrickHand(
                    fontSize: 16,
                    height: 20 / 16,
                    color: AppColors.gray6,
                    letterSpacing: 2,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.black),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      offset: const Offset(0, 4),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(Icons.bookmark, size: 16, color: AppColors.gray6),
              ),
              const SizedBox(width: 4),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.black),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      offset: const Offset(0, 4),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(Icons.rocket_launch, size: 16, color: AppColors.gray6),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            category,
            style: GoogleFonts.patrickHand(
              fontSize: 16,
              color: AppColors.gray3,
              letterSpacing: 0.32,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: GoogleFonts.patrickHand(
              fontSize: 16,
              color: AppColors.gray6,
              letterSpacing: 0.32,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'View more',
                style: GoogleFonts.patrickHand(
                  fontSize: 14,
                  height: 18 / 14,
                  color: AppColors.gray6,
                  letterSpacing: 0.28,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 24,
                color: AppColors.gray6,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
