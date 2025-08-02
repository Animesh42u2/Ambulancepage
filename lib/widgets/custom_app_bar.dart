import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Custom app bar widget for emergency medical services application
/// Implements Emergency Clarity Design with contextual actions and accessibility
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// The title to display in the app bar
  final String title;

  /// Whether to show the back button (defaults to true when there's a previous route)
  final bool showBackButton;

  /// Custom leading widget (overrides back button if provided)
  final Widget? leading;

  /// List of action widgets to display on the right side
  final List<Widget>? actions;

  /// Whether to show emergency call button (defaults to false)
  final bool showEmergencyCall;

  /// Callback for emergency call button tap
  final VoidCallback? onEmergencyCall;

  /// Whether to center the title (defaults to true)
  final bool centerTitle;

  /// Custom background color (uses theme color if not provided)
  final Color? backgroundColor;

  /// Custom foreground color (uses theme color if not provided)
  final Color? foregroundColor;

  /// Elevation of the app bar (defaults to 0 for flat design)
  final double elevation;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.leading,
    this.actions,
    this.showEmergencyCall = false,
    this.onEmergencyCall,
    this.centerTitle = true,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canPop = Navigator.of(context).canPop();

    // Build actions list with emergency call button if needed
    List<Widget> appBarActions = [];

    // Add emergency call button if enabled
    if (showEmergencyCall) {
      appBarActions.add(
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: IconButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              onEmergencyCall?.call();
            },
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.colorScheme.error,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.phone,
                color: theme.colorScheme.onError,
                size: 20,
              ),
            ),
            tooltip: 'Emergency Call',
          ),
        ),
      );
    }

    // Add custom actions
    if (actions != null) {
      appBarActions.addAll(actions!);
    }

    return AppBar(
      title: Text(
        title,
        style: theme.textTheme.titleLarge?.copyWith(
          color: foregroundColor ?? theme.appBarTheme.foregroundColor,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? theme.appBarTheme.backgroundColor,
      foregroundColor: foregroundColor ?? theme.appBarTheme.foregroundColor,
      elevation: elevation,
      surfaceTintColor: Colors.transparent,
      leading: leading ??
          (canPop && showBackButton ? _buildBackButton(context) : null),
      actions: appBarActions.isNotEmpty ? appBarActions : null,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: theme.brightness == Brightness.light
            ? Brightness.dark
            : Brightness.light,
        statusBarBrightness: theme.brightness,
      ),
    );
  }

  /// Builds the back button with haptic feedback
  Widget _buildBackButton(BuildContext context) {
    return IconButton(
      onPressed: () {
        HapticFeedback.lightImpact();
        Navigator.of(context).pop();
      },
      icon: const Icon(Icons.arrow_back_ios),
      tooltip: 'Back',
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  /// Factory constructor for home screen app bar
  factory CustomAppBar.home({
    Key? key,
    required String title,
    List<Widget>? actions,
    bool showEmergencyCall = true,
    VoidCallback? onEmergencyCall,
  }) {
    return CustomAppBar(
      key: key,
      title: title,
      showBackButton: false,
      actions: actions,
      showEmergencyCall: showEmergencyCall,
      onEmergencyCall: onEmergencyCall,
    );
  }

  /// Factory constructor for booking screens
  factory CustomAppBar.booking({
    Key? key,
    required String title,
    VoidCallback? onEmergencyCall,
  }) {
    return CustomAppBar(
      key: key,
      title: title,
      showEmergencyCall: true,
      onEmergencyCall: onEmergencyCall,
    );
  }

  /// Factory constructor for tracking screen
  factory CustomAppBar.tracking({
    Key? key,
    required String title,
    List<Widget>? actions,
  }) {
    return CustomAppBar(
      key: key,
      title: title,
      actions: actions,
      showEmergencyCall: false,
    );
  }

  /// Factory constructor for history screen
  factory CustomAppBar.history({
    Key? key,
    required String title,
    List<Widget>? actions,
  }) {
    return CustomAppBar(
      key: key,
      title: title,
      actions: actions,
      showEmergencyCall: false,
    );
  }
}
