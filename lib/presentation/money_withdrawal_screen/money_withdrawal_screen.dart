import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/bank_account_widget.dart';
import './widgets/coin_balance_card_widget.dart';
import './widgets/withdrawal_form_widget.dart';
import './widgets/withdrawal_summary_modal.dart';

class MoneyWithdrawalScreen extends StatefulWidget {
  const MoneyWithdrawalScreen({super.key});

  @override
  State<MoneyWithdrawalScreen> createState() => _MoneyWithdrawalScreenState();
}

class _MoneyWithdrawalScreenState extends State<MoneyWithdrawalScreen> {
  // Mock user data
  double _coinBalance = 2500.0;
  final double _conversionRate = 100.0; // 100 coins = ₹1
  double _withdrawalAmount = 0.0;
  Map<String, dynamic>? _savedBankAccount;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _loadSavedAccount();
  }

  void _loadSavedAccount() {
    // Mock saved account - in real app, load from secure storage
    setState(() {
      _savedBankAccount = {
        'accountNumber': '1234567890123456',
        'ifscCode': 'SBIN0001234',
        'accountHolder': 'Rajesh Kumar',
        'bankName': 'State Bank of India',
      };
    });
  }

  void _handleAccountSaved(Map<String, dynamic> accountData) {
    setState(() {
      _savedBankAccount = accountData;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: Colors.white,
              size: 20,
            ),
            SizedBox(width: 2.w),
            const Expanded(child: Text('Bank account saved successfully')),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  void _showWithdrawalSummary() {
    if (_withdrawalAmount < 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              CustomIconWidget(
                iconName: 'error_outline',
                color: Colors.white,
                size: 20,
              ),
              SizedBox(width: 2.w),
              const Expanded(child: Text('Minimum withdrawal is 100 coins')),
            ],
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
      return;
    }

    if (_savedBankAccount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              CustomIconWidget(
                iconName: 'error_outline',
                color: Colors.white,
                size: 20,
              ),
              SizedBox(width: 2.w),
              const Expanded(
                  child: Text('Please add bank account details first')),
            ],
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => WithdrawalSummaryModal(
        coinAmount: _withdrawalAmount,
        rupeeAmount: _withdrawalAmount / _conversionRate,
        bankAccount: _savedBankAccount!,
        onConfirm: _processWithdrawal,
        onCancel: () => Navigator.pop(context),
      ),
    );
  }

  void _processWithdrawal() {
    Navigator.pop(context); // Close summary modal

    setState(() => _isProcessing = true);

    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      setState(() {
        _coinBalance -= _withdrawalAmount;
        _withdrawalAmount = 0.0;
        _isProcessing = false;
      });

      _showSuccessDialog();
    });
  }

  void _showSuccessDialog() {
    final theme = Theme.of(context);
    final requestId = 'WD${DateTime.now().millisecondsSinceEpoch}';
    final expectedDate = DateTime.now().add(const Duration(days: 3));

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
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
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: CustomIconWidget(
                  iconName: 'check_circle',
                  color: theme.colorScheme.primary,
                  size: 60,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                'Withdrawal Requested!',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.primary,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                'Your withdrawal request has been submitted successfully',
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Request ID',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          requestId,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 1.5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Expected Transfer',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          '${expectedDate.day}/${expectedDate.month}/${expectedDate.year}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 3.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Close success dialog
                    Navigator.pushNamed(context, '/transaction-history-screen');
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                  ),
                  child: const Text('View Transaction History'),
                ),
              ),
              SizedBox(height: 1.h),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close success dialog
                    Navigator.pop(context); // Go back to profile
                  },
                  child: const Text('Back to Profile'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Withdraw Money',
        variant: AppBarVariant.standard,
      ),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CoinBalanceCardWidget(
                    coinBalance: _coinBalance,
                    conversionRate: _conversionRate,
                  ),
                  SizedBox(height: 3.h),
                  WithdrawalFormWidget(
                    maxCoins: _coinBalance,
                    currentAmount: _withdrawalAmount,
                    onAmountChanged: (amount) {
                      setState(() => _withdrawalAmount = amount);
                    },
                  ),
                  SizedBox(height: 3.h),
                  BankAccountWidget(
                    savedAccount: _savedBankAccount,
                    onAccountSaved: _handleAccountSaved,
                  ),
                  SizedBox(height: 3.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed:
                          _withdrawalAmount >= 100 && _savedBankAccount != null
                              ? _showWithdrawalSummary
                              : null,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName: 'send',
                            color: _withdrawalAmount >= 100 &&
                                    _savedBankAccount != null
                                ? theme.colorScheme.onPrimary
                                : theme.colorScheme.onSurface
                                    .withValues(alpha: 0.38),
                            size: 20,
                          ),
                          SizedBox(width: 2.w),
                          const Text('Request Withdrawal'),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                            context, '/transaction-history-screen');
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName: 'history',
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                          SizedBox(width: 2.w),
                          const Text('Transaction History'),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
          if (_isProcessing)
            Container(
              color: Colors.black.withValues(alpha: 0.5),
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        color: theme.colorScheme.primary,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Processing withdrawal...',
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
