import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Navigation item for the bottom bar
class BottomNavItem {
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final String route;
  final bool showBadge;
  final String? badgeText;

  const BottomNavItem({
    required this.icon,
    this.activeIcon,
    required this.label,
    required this.route,
    this.showBadge = false,
    this.badgeText,
  });
}

/// Custom bottom navigation bar for emergency medical services application
/// Implements status-aware navigation with badge indicators for active bookings
class CustomBottomBar extends StatelessWidget {
  /// Current selected index
  final int currentIndex;

  /// Callback when a tab is tapped
  final Function(int) onTap;

  /// Whether to show active booking badge on home tab
  final bool hasActiveBooking;

  /// Number of active bookings (for badge text)
  final int activeBookingCount;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.hasActiveBooking = false,
    this.activeBookingCount = 0,
  });

  /// Navigation items for the bottom bar
  static const List<BottomNavItem> _navItems = [
    BottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Home',
      route: '/home-screen',
    ),
    BottomNavItem(
      icon: Icons.location_on_outlined,
      activeIcon: Icons.location_on,
      label: 'Districts',
      route: '/district-selection',
    ),
    BottomNavItem(
      icon: Icons.local_hospital_outlined,
      activeIcon: Icons.local_hospital,
      label: 'Book',
      route: '/ambulance-booking',
    ),
    BottomNavItem(
      icon: Icons.history_outlined,
      activeIcon: Icons.history,
      label: 'History',
      route: '/booking-history',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.bottomNavigationBarTheme.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_navItems.length, (index) {
              return _buildNavItem(context, index, theme);
            }),
          ),
        ),
      ),
    );
  }

  /// Builds individual navigation item
  Widget _buildNavItem(BuildContext context, int index, ThemeData theme) {
    final item = _navItems[index];
    final isSelected = currentIndex == index;
    final showBadge = index == 0 && hasActiveBooking; // Show badge on home tab

    return Expanded(
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          if (currentIndex != index) {
            onTap(index);
            _navigateToRoute(context, item.route);
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? theme.colorScheme.primary.withValues(alpha: 0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isSelected ? (item.activeIcon ?? item.icon) : item.icon,
                      color: isSelected
                          ? theme.colorScheme.primary
                          : theme.bottomNavigationBarTheme.unselectedItemColor,
                      size: 24,
                    ),
                  ),
                  if (showBadge)
                    Positioned(
                      right: 4,
                      top: 4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.error,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: activeBookingCount > 0
                            ? Text(
                                activeBookingCount > 9
                                    ? '9+'
                                    : '$activeBookingCount',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onError,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              )
                            : null,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: theme.textTheme.labelSmall?.copyWith(
                      color: isSelected
                          ? theme.colorScheme.primary
                          : theme.bottomNavigationBarTheme.unselectedItemColor,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                      fontSize: 12,
                    ) ??
                    const TextStyle(),
                child: Text(
                  item.label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Navigates to the specified route
  void _navigateToRoute(BuildContext context, String route) {
    // Get current route name
    final currentRoute = ModalRoute.of(context)?.settings.name;

    // Only navigate if not already on the target route
    if (currentRoute != route) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        route,
        (route) => false, // Remove all previous routes
      );
    }
  }

  /// Factory constructor for home screen bottom bar
  factory CustomBottomBar.home({
    Key? key,
    required Function(int) onTap,
    bool hasActiveBooking = false,
    int activeBookingCount = 0,
  }) {
    return CustomBottomBar(
      key: key,
      currentIndex: 0,
      onTap: onTap,
      hasActiveBooking: hasActiveBooking,
      activeBookingCount: activeBookingCount,
    );
  }

  /// Factory constructor for district selection bottom bar
  factory CustomBottomBar.districts({
    Key? key,
    required Function(int) onTap,
    bool hasActiveBooking = false,
    int activeBookingCount = 0,
  }) {
    return CustomBottomBar(
      key: key,
      currentIndex: 1,
      onTap: onTap,
      hasActiveBooking: hasActiveBooking,
      activeBookingCount: activeBookingCount,
    );
  }

  /// Factory constructor for booking bottom bar
  factory CustomBottomBar.booking({
    Key? key,
    required Function(int) onTap,
    bool hasActiveBooking = false,
    int activeBookingCount = 0,
  }) {
    return CustomBottomBar(
      key: key,
      currentIndex: 2,
      onTap: onTap,
      hasActiveBooking: hasActiveBooking,
      activeBookingCount: activeBookingCount,
    );
  }

  /// Factory constructor for history bottom bar
  factory CustomBottomBar.history({
    Key? key,
    required Function(int) onTap,
    bool hasActiveBooking = false,
    int activeBookingCount = 0,
  }) {
    return CustomBottomBar(
      key: key,
      currentIndex: 3,
      onTap: onTap,
      hasActiveBooking: hasActiveBooking,
      activeBookingCount: activeBookingCount,
    );
  }
}
