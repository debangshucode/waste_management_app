import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Individual transaction list item widget
/// Displays transaction details with appropriate icons and status colors
class TransactionListItemWidget extends StatelessWidget {
  final Map<String, dynamic> transaction;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const TransactionListItemWidget({
    super.key,
    required this.transaction,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final transactionType = transaction['type'] as String;
    final amount = transaction['amount'] as int;
    final status = transaction['status'] as String;
    final timestamp = transaction['timestamp'] as DateTime;

    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildTransactionIcon(context, transactionType, status),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          _getTransactionTitle(transactionType),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        _formatAmount(transactionType, amount),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: _getAmountColor(context, transactionType),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 0.5.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          _formatDateTime(timestamp),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.textTheme.bodySmall?.color
                                ?.withValues(alpha: 0.7),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      _buildStatusChip(context, status),
                    ],
                  ),
                  if (transaction['thumbnail'] != null) ...[
                    SizedBox(height: 1.h),
                    _buildThumbnail(context),
                  ],
                  if (transaction['requestId'] != null) ...[
                    SizedBox(height: 0.5.h),
                    Text(
                      'ID: ${transaction['requestId']}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.textTheme.bodySmall?.color
                            ?.withValues(alpha: 0.6),
                        fontFamily: 'monospace',
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionIcon(
      BuildContext context, String type, String status) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    String iconName;
    Color iconColor;
    Color backgroundColor;

    switch (type) {
      case 'earning':
        iconName = 'add_circle';
        iconColor = const Color(0xFF4CAF50);
        backgroundColor = const Color(0xFF4CAF50).withValues(alpha: 0.15);
        break;
      case 'withdrawal':
        iconName = 'account_balance';
        iconColor = const Color(0xFF2196F3);
        backgroundColor = const Color(0xFF2196F3).withValues(alpha: 0.15);
        break;
      case 'bonus':
        iconName = 'stars';
        iconColor = const Color(0xFFFFA726);
        backgroundColor = const Color(0xFFFFA726).withValues(alpha: 0.15);
        break;
      default:
        iconName = 'monetization_on';
        iconColor = colorScheme.primary;
        backgroundColor = colorScheme.primary.withValues(alpha: 0.15);
    }

    return Container(
      width: 12.w,
      height: 12.w,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: CustomIconWidget(
          iconName: iconName,
          color: iconColor,
          size: 6.w,
        ),
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context, String status) {
    final theme = Theme.of(context);

    Color chipColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'completed':
      case 'verified':
        chipColor = const Color(0xFF4CAF50).withValues(alpha: 0.15);
        textColor = const Color(0xFF4CAF50);
        break;
      case 'processing':
      case 'pending':
        chipColor = const Color(0xFFFFA726).withValues(alpha: 0.15);
        textColor = const Color(0xFFFFA726);
        break;
      case 'failed':
      case 'rejected':
        chipColor = const Color(0xFFF44336).withValues(alpha: 0.15);
        textColor = const Color(0xFFF44336);
        break;
      default:
        chipColor = theme.colorScheme.surfaceContainerHighest;
        textColor = theme.textTheme.bodySmall?.color ?? Colors.grey;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      decoration: BoxDecoration(
        color: chipColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: theme.textTheme.labelSmall?.copyWith(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 10.sp,
        ),
      ),
    );
  }

  Widget _buildThumbnail(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CustomImageWidget(
        imageUrl: transaction['thumbnail'] as String,
        width: 20.w,
        height: 15.w,
        fit: BoxFit.cover,
        semanticLabel:
            transaction['thumbnailLabel'] as String? ?? 'Waste photo thumbnail',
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

  String _formatAmount(String type, int amount) {
    final prefix = type == 'earning' || type == 'bonus' ? '+' : '-';
    return '$prefix$amount coins';
  }

  Color _getAmountColor(BuildContext context, String type) {
    switch (type) {
      case 'earning':
      case 'bonus':
        return const Color(0xFF4CAF50);
      case 'withdrawal':
        return const Color(0xFF2196F3);
      default:
        return Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      final hours = dateTime.hour;
      final minutes = dateTime.minute.toString().padLeft(2, '0');
      final period = hours >= 12 ? 'PM' : 'AM';
      final displayHour = hours > 12 ? hours - 12 : (hours == 0 ? 12 : hours);
      return 'Today at $displayHour:$minutes $period';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}
