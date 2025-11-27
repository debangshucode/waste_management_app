import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Widget containing withdrawal amount input and conversion display
class WithdrawalFormWidget extends StatefulWidget {
  final double maxCoins;
  final Function(double) onAmountChanged;
  final double currentAmount;

  const WithdrawalFormWidget({
    super.key,
    required this.maxCoins,
    required this.onAmountChanged,
    required this.currentAmount,
  });

  @override
  State<WithdrawalFormWidget> createState() => _WithdrawalFormWidgetState();
}

class _WithdrawalFormWidgetState extends State<WithdrawalFormWidget> {
  final TextEditingController _amountController = TextEditingController();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    if (widget.currentAmount > 0) {
      _amountController.text = widget.currentAmount.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _validateAndUpdate(String value) {
    setState(() {
      if (value.isEmpty) {
        _errorText = null;
        widget.onAmountChanged(0);
        return;
      }

      final amount = double.tryParse(value);
      if (amount == null) {
        _errorText = 'Please enter a valid number';
        return;
      }

      if (amount < 100) {
        _errorText = 'Minimum withdrawal is 100 coins';
        widget.onAmountChanged(0);
        return;
      }

      if (amount % 100 != 0) {
        _errorText = 'Amount must be in multiples of 100';
        widget.onAmountChanged(0);
        return;
      }

      if (amount > widget.maxCoins) {
        _errorText = 'Insufficient balance';
        widget.onAmountChanged(0);
        return;
      }

      _errorText = null;
      widget.onAmountChanged(amount);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rupeeEquivalent = widget.currentAmount / 100;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Withdrawal Amount',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              labelText: 'Enter coins to withdraw',
              hintText: '100',
              errorText: _errorText,
              prefixIcon: Padding(
                padding: EdgeInsets.all(3.w),
                child: CustomIconWidget(
                  iconName: 'monetization_on',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
              ),
              suffixText: 'Coins',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: _validateAndUpdate,
          ),
          SizedBox(height: 2.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color:
                  theme.colorScheme.secondaryContainer.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.secondary.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'currency_rupee',
                      color: theme.colorScheme.secondary,
                      size: 20,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'You will receive',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Text(
                  '₹ ${rupeeEquivalent.toStringAsFixed(2)}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 2.h),
          Slider(
            value: widget.currentAmount.clamp(0, widget.maxCoins),
            min: 0,
            max: widget.maxCoins,
            divisions: (widget.maxCoins / 100).floor(),
            label: widget.currentAmount.toStringAsFixed(0),
            onChanged: (value) {
              final roundedValue = (value / 100).floor() * 100.0;
              _amountController.text = roundedValue.toStringAsFixed(0);
              _validateAndUpdate(roundedValue.toStringAsFixed(0));
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '0',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                widget.maxCoins.toStringAsFixed(0),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
