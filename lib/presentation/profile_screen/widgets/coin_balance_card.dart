import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CoinBalanceCard extends StatelessWidget {
  final double coinBalance;
  final double rupeeEquivalent;
  final VoidCallback onWithdrawTap;

  const CoinBalanceCard({
    super.key,
    required this.coinBalance,
    required this.rupeeEquivalent,
    required this.onWithdrawTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canWithdraw = coinBalance >= 100;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(3.w),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomIconWidget(
                iconName: 'monetization_on',
                color: theme.colorScheme.onPrimary,
                size: 8.w,
              ),
              SizedBox(width: 2.w),
              Text(
                'Coin Balance',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            coinBalance.toStringAsFixed(0),
            style: GoogleFonts.jetBrainsMono(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onPrimary,
            ),
          ),
          SizedBox(height: 1.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
            decoration: BoxDecoration(
              color: theme.colorScheme.onPrimary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(2.w),
            ),
            child: Text(
              '₹${rupeeEquivalent.toStringAsFixed(2)}',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ),
          SizedBox(height: 2.h),
          SizedBox(
            width: double.infinity,
            height: 6.h,
            child: ElevatedButton(
              onPressed: canWithdraw ? onWithdrawTap : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.secondary,
                foregroundColor: theme.colorScheme.onSecondary,
                disabledBackgroundColor:
                    theme.colorScheme.onPrimary.withValues(alpha: 0.3),
                disabledForegroundColor:
                    theme.colorScheme.onPrimary.withValues(alpha: 0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2.w),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'account_balance_wallet',
                    color: canWithdraw
                        ? theme.colorScheme.onSecondary
                        : theme.colorScheme.onPrimary.withValues(alpha: 0.5),
                    size: 5.w,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    canWithdraw
                        ? 'Withdraw Money'
                        : 'Minimum 100 coins required',
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
