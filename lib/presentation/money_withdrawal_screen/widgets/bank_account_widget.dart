import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Widget for displaying and managing bank account details
class BankAccountWidget extends StatefulWidget {
  final Map<String, dynamic>? savedAccount;
  final Function(Map<String, dynamic>) onAccountSaved;

  const BankAccountWidget({
    super.key,
    this.savedAccount,
    required this.onAccountSaved,
  });

  @override
  State<BankAccountWidget> createState() => _BankAccountWidgetState();
}

class _BankAccountWidgetState extends State<BankAccountWidget> {
  bool _isEditing = false;
  final _formKey = GlobalKey<FormState>();
  final _accountNumberController = TextEditingController();
  final _ifscController = TextEditingController();
  final _accountHolderController = TextEditingController();
  String? _selectedBank;

  final List<String> _banks = [
    'State Bank of India',
    'HDFC Bank',
    'ICICI Bank',
    'Axis Bank',
    'Punjab National Bank',
    'Bank of Baroda',
    'Canara Bank',
    'Union Bank of India',
    'Bank of India',
    'Indian Bank',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.savedAccount != null) {
      _accountNumberController.text =
          widget.savedAccount!['accountNumber'] ?? '';
      _ifscController.text = widget.savedAccount!['ifscCode'] ?? '';
      _accountHolderController.text =
          widget.savedAccount!['accountHolder'] ?? '';
      _selectedBank = widget.savedAccount!['bankName'];
    }
  }

  @override
  void dispose() {
    _accountNumberController.dispose();
    _ifscController.dispose();
    _accountHolderController.dispose();
    super.dispose();
  }

  String _maskAccountNumber(String accountNumber) {
    if (accountNumber.length <= 4) return accountNumber;
    return 'XXXX${accountNumber.substring(accountNumber.length - 4)}';
  }

  void _saveAccount() {
    if (_formKey.currentState?.validate() ?? false) {
      final accountData = {
        'accountNumber': _accountNumberController.text,
        'ifscCode': _ifscController.text.toUpperCase(),
        'accountHolder': _accountHolderController.text,
        'bankName': _selectedBank,
      };
      widget.onAccountSaved(accountData);
      setState(() => _isEditing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (widget.savedAccount != null && !_isEditing) {
      return _buildSavedAccountView(theme);
    }

    return _buildAccountForm(theme);
  }

  Widget _buildSavedAccountView(ThemeData theme) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Bank Account',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton.icon(
                onPressed: () => setState(() => _isEditing = true),
                icon: CustomIconWidget(
                  iconName: 'edit',
                  color: theme.colorScheme.primary,
                  size: 18,
                ),
                label: Text('Change'),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          _buildInfoRow(
            theme,
            'Bank Name',
            widget.savedAccount!['bankName'] ?? '',
            'account_balance',
          ),
          SizedBox(height: 1.5.h),
          _buildInfoRow(
            theme,
            'Account Holder',
            widget.savedAccount!['accountHolder'] ?? '',
            'person',
          ),
          SizedBox(height: 1.5.h),
          _buildInfoRow(
            theme,
            'Account Number',
            _maskAccountNumber(widget.savedAccount!['accountNumber'] ?? ''),
            'credit_card',
          ),
          SizedBox(height: 1.5.h),
          _buildInfoRow(
            theme,
            'IFSC Code',
            widget.savedAccount!['ifscCode'] ?? '',
            'qr_code',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      ThemeData theme, String label, String value, String iconName) {
    return Row(
      children: [
        CustomIconWidget(
          iconName: iconName,
          color: theme.colorScheme.primary.withValues(alpha: 0.7),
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
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAccountForm(ThemeData theme) {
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
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.savedAccount == null
                  ? 'Add Bank Account'
                  : 'Edit Bank Account',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),
            DropdownButtonFormField<String>(
              initialValue: _selectedBank,
              decoration: InputDecoration(
                labelText: 'Select Bank',
                prefixIcon: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'account_balance',
                    color: theme.colorScheme.primary,
                    size: 24,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: _banks.map((bank) {
                return DropdownMenuItem(
                  value: bank,
                  child: Text(bank),
                );
              }).toList(),
              onChanged: (value) => setState(() => _selectedBank = value),
              validator: (value) =>
                  value == null ? 'Please select a bank' : null,
            ),
            SizedBox(height: 2.h),
            TextFormField(
              controller: _accountHolderController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Account Holder Name',
                prefixIcon: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'person',
                    color: theme.colorScheme.primary,
                    size: 24,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter account holder name';
                }
                if (value.length < 3) {
                  return 'Name must be at least 3 characters';
                }
                return null;
              },
            ),
            SizedBox(height: 2.h),
            TextFormField(
              controller: _accountNumberController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(18),
              ],
              decoration: InputDecoration(
                labelText: 'Account Number',
                prefixIcon: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'credit_card',
                    color: theme.colorScheme.primary,
                    size: 24,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter account number';
                }
                if (value.length < 9 || value.length > 18) {
                  return 'Invalid account number';
                }
                return null;
              },
            ),
            SizedBox(height: 2.h),
            TextFormField(
              controller: _ifscController,
              textCapitalization: TextCapitalization.characters,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                LengthLimitingTextInputFormatter(11),
              ],
              decoration: InputDecoration(
                labelText: 'IFSC Code',
                hintText: 'SBIN0001234',
                prefixIcon: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'qr_code',
                    color: theme.colorScheme.primary,
                    size: 24,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter IFSC code';
                }
                if (value.length != 11) {
                  return 'IFSC code must be 11 characters';
                }
                final regex = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
                if (!regex.hasMatch(value.toUpperCase())) {
                  return 'Invalid IFSC code format';
                }
                return null;
              },
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                if (widget.savedAccount != null)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _isEditing = false),
                      child: Text('Cancel'),
                    ),
                  ),
                if (widget.savedAccount != null) SizedBox(width: 3.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveAccount,
                    child: Text('Save Account'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
