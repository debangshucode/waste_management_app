import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Modal dialog showing withdrawal request summary
class WithdrawalSummaryModal extends StatelessWidget {
  final double coinAmount;
  final double rupeeAmount;
  final Map<String, dynamic> bankAccount;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const WithdrawalSummaryModal({
    super.key,
    required this.coinAmount,
    required this.rupeeAmount,
    required this.bankAccount,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        constraints: BoxConstraints(maxWidth: 90.w),
        padding: EdgeInsets.all(5.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color:
                    theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'account_balance_wallet',
                color: theme.colorScheme.primary,
                size: 40,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Confirm Withdrawal',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Please review your withdrawal details',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 3.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildSummaryRow(
                    theme,
                    'Withdrawal Amount',
                    '${coinAmount.toStringAsFixed(0)} Coins',
                    'monetization_on',
                  ),
                  Divider(height: 3.h),
                  _buildSummaryRow(
                    theme,
                    'You will receive',
                    '₹ ${rupeeAmount.toStringAsFixed(2)}',
                    'currency_rupee',
                    isHighlighted: true,
                  ),
                  Divider(height: 3.h),
                  _buildSummaryRow(
                    theme,
                    'Bank Account',
                    'XXXX${(bankAccount['accountNumber'] as String).substring((bankAccount['accountNumber'] as String).length - 4)}',
                    'account_balance',
                  ),
                  SizedBox(height: 1.h),
                  _buildSummaryRow(
                    theme,
                    'Account Holder',
                    bankAccount['accountHolder'] ?? '',
                    'person',
                  ),
                ],
              ),
            ),
            SizedBox(height: 3.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color:
                    theme.colorScheme.tertiaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: theme.colorScheme.tertiary.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'info_outline',
                    color: theme.colorScheme.tertiary,
                    size: 20,
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      'Transfer will be processed in 2-3 business days',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                    ),
                    child: Text('Cancel'),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                    ),
                    child: Text('Confirm'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    ThemeData theme,
    String label,
    String value,
    String iconName, {
    bool isHighlighted = false,
  }) {
    return Row(
      children: [
        CustomIconWidget(
          iconName: iconName,
          color: isHighlighted
              ? theme.colorScheme.secondary
              : theme.colorScheme.primary.withValues(alpha: 0.7),
          size: 20,
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                value,
                style: isHighlighted
                    ? theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.secondary,
                        fontWeight: FontWeight.w700,
                      )
                    : theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
