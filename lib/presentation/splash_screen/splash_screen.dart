import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';

/// Splash screen for WasteWise Plus application
/// Handles app initialization and determines user navigation path
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  bool _isInitializing = true;
  String _initializationStatus = 'Initializing...';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
    _hideSystemUI();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _showSystemUI();
    super.dispose();
  }

  /// Setup logo animations
  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _animationController.forward();
  }

  /// Hide system UI for immersive splash experience
  void _hideSystemUI() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  /// Restore system UI
  void _showSystemUI() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  /// Initialize app services and determine navigation path
  Future<void> _initializeApp() async {
    try {
      // Step 1: Check authentication status
      setState(() => _initializationStatus = 'Checking authentication...');
      await Future.delayed(const Duration(milliseconds: 500));
      final bool isAuthenticated = await _checkAuthenticationStatus();

      // Step 2: Load user preferences
      setState(() => _initializationStatus = 'Loading preferences...');
      await Future.delayed(const Duration(milliseconds: 400));
      await _loadUserPreferences();

      // Step 3: Sync offline data
      setState(() => _initializationStatus = 'Syncing data...');
      await Future.delayed(const Duration(milliseconds: 600));
      await _syncOfflineData();

      // Step 4: Prepare cached data
      setState(() => _initializationStatus = 'Preparing app...');
      await Future.delayed(const Duration(milliseconds: 500));
      await _prepareCachedData();

      // Wait for animation to complete
      await _animationController.forward();
      await Future.delayed(const Duration(milliseconds: 500));

      // Navigate based on authentication status
      if (!mounted) return;

      if (isAuthenticated) {
        _navigateToCameraCapture();
      } else {
        _navigateToLogin();
      }
    } catch (e) {
      // Handle initialization errors
      if (!mounted) return;
      _showRetryOption();
    }
  }

  /// Check if user is authenticated
  Future<bool> _checkAuthenticationStatus() async {
    // Simulate authentication check
    // In production: Check secure storage for auth token
    await Future.delayed(const Duration(milliseconds: 300));
    return false; // Default to not authenticated for new users
  }

  /// Load user preferences from local storage
  Future<void> _loadUserPreferences() async {
    // Simulate loading preferences
    // In production: Load from SharedPreferences
    await Future.delayed(const Duration(milliseconds: 200));
  }

  /// Sync offline waste images with backend
  Future<void> _syncOfflineData() async {
    // Simulate data sync
    // In production: Upload pending images, sync coin balance
    await Future.delayed(const Duration(milliseconds: 400));
  }

  /// Prepare cached coin balance and user data
  Future<void> _prepareCachedData() async {
    // Simulate cache preparation
    // In production: Load cached data from SQLite
    await Future.delayed(const Duration(milliseconds: 300));
  }

  /// Navigate to camera capture screen (primary use case)
  void _navigateToCameraCapture() {
    Navigator.pushReplacementNamed(context, '/camera-capture-screen');
  }

  /// Navigate to login screen
  void _navigateToLogin() {
    // For now, navigate to camera capture as login screen not specified
    Navigator.pushReplacementNamed(context, '/camera-capture-screen');
  }

  /// Show retry option on initialization failure
  void _showRetryOption() {
    setState(() => _isInitializing = false);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Initialization Failed'),
        content: const Text(
          'Unable to initialize the app. Please check your internet connection and try again.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() => _isInitializing = true);
              _initializeApp();
            },
            child: const Text('RETRY'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primaryContainer,
              theme.colorScheme.secondary.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Animated logo
              AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Opacity(
                      opacity: _fadeAnimation.value,
                      child: child,
                    ),
                  );
                },
                child: _buildLogo(theme),
              ),

              const SizedBox(height: 32),

              // App name
              AnimatedBuilder(
                animation: _fadeAnimation,
                builder: (context, child) {
                  return Opacity(
                    opacity: _fadeAnimation.value,
                    child: child,
                  );
                },
                child: Text(
                  'WasteWise Plus',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Tagline
              AnimatedBuilder(
                animation: _fadeAnimation,
                builder: (context, child) {
                  return Opacity(
                    opacity: _fadeAnimation.value * 0.9,
                    child: child,
                  );
                },
                child: Text(
                  'Earn Rewards for Clean Environment',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              const Spacer(flex: 1),

              // Loading indicator
              if (_isInitializing) ...[
                SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      theme.colorScheme.onPrimary,
                    ),
                    strokeWidth: 3,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _initializationStatus,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.8),
                  ),
                ),
              ],

              const Spacer(flex: 1),

              // Version info
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  'Version 1.0.0',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build app logo with waste/recycling iconography
  Widget _buildLogo(ThemeData theme) {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Recycling symbol background
            CustomIconWidget(
              iconName: 'recycling',
              size: 80,
              color: theme.colorScheme.primary.withValues(alpha: 0.2),
            ),

            // Main waste bin icon
            CustomIconWidget(
              iconName: 'delete_outline',
              size: 64,
              color: theme.colorScheme.primary,
            ),

            // Coin indicator overlay
            Positioned(
              right: 20,
              top: 20,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: theme.colorScheme.secondary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.colorScheme.surface,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: CustomIconWidget(
                    iconName: 'monetization_on',
                    size: 18,
                    color: theme.colorScheme.onSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
