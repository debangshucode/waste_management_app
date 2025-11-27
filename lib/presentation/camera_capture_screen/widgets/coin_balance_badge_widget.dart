import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CoinBalanceBadgeWidget extends StatelessWidget {
  final double coinBalance;
  final bool isOfflineMode;

  const CoinBalanceBadgeWidget({
    super.key,
    required this.coinBalance,
    required this.isOfflineMode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(6.w),
        border: Border.all(
          color: theme.colorScheme.secondary.withValues(alpha: 0.5),
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: 'monetization_on',
            color: theme.colorScheme.secondary,
            size: 5.w,
          ),
          SizedBox(width: 2.w),
          Text(
            coinBalance.toStringAsFixed(0),
            style: GoogleFonts.jetBrainsMono(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.secondary,
            ),
          ),
          if (isOfflineMode) ...[
            SizedBox(width: 2.w),
            CustomIconWidget(
              iconName: 'cloud_off',
              color: Colors.orange,
              size: 4.w,
            ),
          ],
        ],
      ),
    );
  }
}
