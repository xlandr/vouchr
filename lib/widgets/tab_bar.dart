import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class VouchRTabBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const VouchRTabBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.16),
            offset: const Offset(0, -4),
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _TabIcon(
              icon: Icons.home_outlined,
              selectedIcon: Icons.home,
              isSelected: currentIndex == 0,
              onTap: () => onTap(0),
            ),
            _TabIcon(
              icon: Icons.search,
              isSelected: currentIndex == 1,
              onTap: () => onTap(1),
            ),
            _TabIcon(
              icon: Icons.bolt_outlined,
              isSelected: currentIndex == 2,
              onTap: () => onTap(2),
            ),
            _TabIcon(
              icon: Icons.bookmark_border,
              isSelected: currentIndex == 3,
              onTap: () => onTap(3),
            ),
            _TabIcon(
              icon: Icons.person_outline,
              isSelected: currentIndex == 4,
              onTap: () => onTap(4),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabIcon extends StatelessWidget {
  final IconData icon;
  final IconData? selectedIcon;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabIcon({
    required this.icon,
    this.selectedIcon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Icon(
          isSelected && selectedIcon != null ? selectedIcon! : icon,
          size: 24,
          color: AppColors.gray6,
        ),
      ),
    );
  }
}
