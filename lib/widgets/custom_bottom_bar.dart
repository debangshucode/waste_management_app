import 'package:flutter/material.dart';

/// Navigation item configuration for bottom bar
enum BottomNavItem {
  capture,
  gallery,
  profile,
}

/// Custom bottom navigation bar for waste management app
/// Implements tab bar navigation with camera capture as central action
class CustomBottomBar extends StatelessWidget {
  final BottomNavItem currentItem;
  final Function(BottomNavItem) onItemSelected;

  const CustomBottomBar({
    super.key,
    required this.currentItem,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 72,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context: context,
                item: BottomNavItem.capture,
                icon: Icons.camera_alt_outlined,
                activeIcon: Icons.camera_alt,
                label: 'Capture',
              ),
              _buildNavItem(
                context: context,
                item: BottomNavItem.gallery,
                icon: Icons.photo_library_outlined,
                activeIcon: Icons.photo_library,
                label: 'Gallery',
              ),
              _buildNavItem(
                context: context,
                item: BottomNavItem.profile,
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required BottomNavItem item,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isSelected = currentItem == item;

    final itemColor = isSelected
        ? colorScheme.primary
        : theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.6);

    return Expanded(
      child: InkWell(
        onTap: () {
          if (!isSelected) {
            onItemSelected(item);
            _navigateToScreen(context, item);
          }
        },
        splashColor: colorScheme.primary.withValues(alpha: 0.1),
        highlightColor: colorScheme.primary.withValues(alpha: 0.05),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: Icon(
                  isSelected ? activeIcon : icon,
                  size: 28,
                  color: itemColor,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                style: theme.textTheme.labelMedium!.copyWith(
                  color: itemColor,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToScreen(BuildContext context, BottomNavItem item) {
    String route;

    switch (item) {
      case BottomNavItem.capture:
        route = '/camera-capture-screen';
        break;
      case BottomNavItem.gallery:
        route = '/camera-capture-screen'; // Gallery is part of camera screen
        break;
      case BottomNavItem.profile:
        route = '/profile-screen';
        break;
    }

    Navigator.pushReplacementNamed(context, route);
  }
}
