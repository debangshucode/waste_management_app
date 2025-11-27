import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Modal bottom sheet showing detailed transaction information
/// Includes admin verification notes for rejected photos
class TransactionDetailsModal extends StatelessWidget {
  final Map<String, dynamic> transaction;

  const TransactionDetailsModal({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 12.w,
                    height: 0.5.h,
                    decoration: BoxDecoration(
                      color: colorScheme.outline.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                SizedBox(height: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Transaction Details',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: CustomIconWidget(
                        iconName: 'close',
                        color: theme.textTheme.bodyMedium?.color,
                        size: 6.w,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                _buildDetailRow(
                  context,
                  'Type',
                  _getTransactionTitle(transaction['type'] as String),
                ),
                _buildDetailRow(
                  context,
                  'Amount',
                  '${transaction['amount']} coins',
                ),
                _buildDetailRow(
                  context,
                  'Status',
                  transaction['status'] as String,
                ),
                _buildDetailRow(
                  context,
                  'Date & Time',
                  _formatFullDateTime(transaction['timestamp'] as DateTime),
                ),
                if (transaction['requestId'] != null)
                  _buildDetailRow(
                    context,
                    'Request ID',
                    transaction['requestId'] as String,
                  ),
                if (transaction['bankDetails'] != null)
                  _buildDetailRow(
                    context,
                    'Bank Account',
                    transaction['bankDetails'] as String,
                  ),
                if (transaction['adminNote'] != null) ...[
                  SizedBox(height: 2.h),
                  Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFA726).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFFFA726).withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'info',
                              color: const Color(0xFFFFA726),
                              size: 5.w,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              'Admin Note',
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: const Color(0xFFFFA726),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          transaction['adminNote'] as String,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
                if (transaction['thumbnail'] != null) ...[
                  SizedBox(height: 3.h),
                  Text(
                    'Waste Photo',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CustomImageWidget(
                      imageUrl: transaction['thumbnail'] as String,
                      width: double.infinity,
                      height: 30.h,
                      fit: BoxFit.cover,
                      semanticLabel: transaction['thumbnailLabel'] as String? ??
                          'Waste photo',
                    ),
                  ),
                ],
                SizedBox(height: 3.h),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                          _shareReceipt(context);
                        },
                        icon: CustomIconWidget(
                          iconName: 'share',
                          color: colorScheme.primary,
                          size: 5.w,
                        ),
                        label: const Text('Share Receipt'),
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                          _reportIssue(context);
                        },
                        icon: CustomIconWidget(
                          iconName: 'flag',
                          color: colorScheme.error,
                          size: 5.w,
                        ),
                        label: const Text('Report Issue'),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  String _getTransactionTitle(String type) {
    switch (type) {
      case 'earning':
        return 'Waste Verified';
      case 'withdrawal':
        return 'Withdrawal Request';
      case 'bonus':
        return 'Bonus Reward';
      default:
        return 'Transaction';
    }
  }

  String _formatFullDateTime(DateTime dateTime) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final day = dateTime.day;
    final month = months[dateTime.month - 1];
    final year = dateTime.year;
    final hours = dateTime.hour;
    final minutes = dateTime.minute.toString().padLeft(2, '0');
    final period = hours >= 12 ? 'PM' : 'AM';
    final displayHour = hours > 12 ? hours - 12 : (hours == 0 ? 12 : hours);

    return '$day $month $year at $displayHour:$minutes $period';
  }

  void _shareReceipt(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Receipt sharing functionality will be implemented'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _reportIssue(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Issue reporting functionality will be implemented'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
