import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App bar variant types for different screens
enum AppBarVariant {
  standard,
  withBalance,
  withActions,
  transparent,
}

/// Custom app bar for waste management app
/// Implements clean environmental tech design with optional coin balance display
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final AppBarVariant variant;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final double? coinBalance;
  final VoidCallback? onBalanceTap;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.variant = AppBarVariant.standard,
    this.actions,
    this.leading,
    this.centerTitle = false,
    this.coinBalance,
    this.onBalanceTap,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final effectiveBackgroundColor = backgroundColor ??
        (variant == AppBarVariant.transparent
            ? Colors.transparent
            : colorScheme.surface);

    final effectiveForegroundColor =
        foregroundColor ?? theme.textTheme.headlineSmall?.color;

    return AppBar(
      backgroundColor: effectiveBackgroundColor,
      foregroundColor: effectiveForegroundColor,
      elevation: variant == AppBarVariant.transparent ? 0 : 1,
      centerTitle: centerTitle,
      leading: leading ?? _buildDefaultLeading(context),
      title: _buildTitle(context),
      actions: _buildActions(context),
    );
  }

  Widget? _buildDefaultLeading(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    if (!canPop) return null;

    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => Navigator.of(context).pop(),
      tooltip: 'Back',
    );
  }

  Widget _buildTitle(BuildContext context) {
    final theme = Theme.of(context);

    if (variant == AppBarVariant.withBalance && coinBalance != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: theme.appBarTheme.titleTextStyle,
          ),
          const SizedBox(width: 12),
          _buildCoinBalanceBadge(context),
        ],
      );
    }

    return Text(
      title,
      style: theme.appBarTheme.titleTextStyle,
    );
  }

  Widget _buildCoinBalanceBadge(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onBalanceTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: colorScheme.secondary.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: colorScheme.secondary.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.monetization_on,
              size: 18,
              color: colorScheme.secondary,
            ),
            const SizedBox(width: 6),
            Text(
              coinBalance!.toStringAsFixed(0),
              style: GoogleFonts.jetBrainsMono(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: colorScheme.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget>? _buildActions(BuildContext context) {
    if (variant == AppBarVariant.withBalance &&
        coinBalance != null &&
        actions == null) {
      return [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: _buildCoinBalanceBadge(context),
        ),
      ];
    }

    return actions;
  }
}

/// Persistent coin balance badge that can be used as an overlay
class CoinBalanceBadge extends StatelessWidget {
  final double coinBalance;
  final double? rupeeEquivalent;
  final VoidCallback? onTap;
  final bool showRupees;

  const CoinBalanceBadge({
    super.key,
    required this.coinBalance,
    this.rupeeEquivalent,
    this.onTap,
    this.showRupees = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow,
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border.all(
              color: colorScheme.secondary.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.monetization_on,
                size: 24,
                color: colorScheme.secondary,
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coinBalance.toStringAsFixed(0),
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.secondary,
                    ),
                  ),
                  if (showRupees && rupeeEquivalent != null)
                    Text(
                      '₹${rupeeEquivalent!.toStringAsFixed(2)}',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: theme.textTheme.bodySmall?.color,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
