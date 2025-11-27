import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class SettingsList extends StatelessWidget {
  final VoidCallback onEditProfileTap;
  final VoidCallback onTransactionHistoryTap;
  final VoidCallback onNotificationSettingsTap;
  final VoidCallback onHelpSupportTap;
  final VoidCallback onPrivacyPolicyTap;
  final VoidCallback onLogoutTap;

  const SettingsList({
    super.key,
    required this.onEditProfileTap,
    required this.onTransactionHistoryTap,
    required this.onNotificationSettingsTap,
    required this.onHelpSupportTap,
    required this.onPrivacyPolicyTap,
    required this.onLogoutTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(3.w),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Text(
              'Settings',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _buildSettingsItem(
            context: context,
            icon: 'edit',
            title: 'Edit Profile',
            onTap: onEditProfileTap,
          ),
          _buildDivider(context),
          _buildSettingsItem(
            context: context,
            icon: 'receipt_long',
            title: 'Transaction History',
            onTap: onTransactionHistoryTap,
          ),
          _buildDivider(context),
          _buildSettingsItem(
            context: context,
            icon: 'notifications',
            title: 'Notification Settings',
            onTap: onNotificationSettingsTap,
          ),
          _buildDivider(context),
          _buildSettingsItem(
            context: context,
            icon: 'help_outline',
            title: 'Help & Support',
            onTap: onHelpSupportTap,
          ),
          _buildDivider(context),
          _buildSettingsItem(
            context: context,
            icon: 'privacy_tip',
            title: 'Privacy Policy',
            onTap: onPrivacyPolicyTap,
          ),
          _buildDivider(context),
          _buildSettingsItem(
            context: context,
            icon: 'logout',
            title: 'Logout',
            onTap: onLogoutTap,
            isDestructive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required BuildContext context,
    required String icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final theme = Theme.of(context);
    final itemColor =
        isDestructive ? theme.colorScheme.error : theme.colorScheme.onSurface;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        constraints: BoxConstraints(minHeight: 6.h),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: icon,
              color: itemColor,
              size: 6.w,
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: itemColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            CustomIconWidget(
              iconName: 'chevron_right',
              color: theme.colorScheme.onSurfaceVariant,
              size: 6.w,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Divider(
        height: 1,
        thickness: 1,
        color: theme.colorScheme.outline,
      ),
    );
  }
}
