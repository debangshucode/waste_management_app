import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/balance_summary_widget.dart';
import './widgets/date_filter_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/transaction_details_modal.dart';
import './widgets/transaction_list_item_widget.dart';

/// Transaction History Screen
/// Displays comprehensive financial activity with mobile-optimized list design
class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String _selectedFilter = 'This Month';
  bool _isLoading = false;
  bool _isLoadingMore = false;
  final ScrollController _scrollController = ScrollController();

  // Mock data for transactions
  final List<Map<String, dynamic>> _allTransactions = [
    {
      "id": 1,
      "type": "earning",
      "amount": 50,
      "status": "Verified",
      "timestamp": DateTime.now().subtract(const Duration(hours: 2)),
      "thumbnail":
          "https://images.unsplash.com/photo-1611746550721-083db531b3e4",
      "thumbnailLabel": "Plastic bottles and containers in a recycling bin",
      "adminNote": null,
    },
    {
      "id": 2,
      "type": "withdrawal",
      "amount": 1000,
      "status": "Processing",
      "timestamp": DateTime.now().subtract(const Duration(days: 1)),
      "requestId": "WD20251127001",
      "bankDetails": "XXXX-XXXX-1234",
      "adminNote": null,
    },
    {
      "id": 3,
      "type": "bonus",
      "amount": 100,
      "status": "Completed",
      "timestamp": DateTime.now().subtract(const Duration(days: 2)),
      "adminNote": "Welcome bonus for new users",
    },
    {
      "id": 4,
      "type": "earning",
      "amount": 30,
      "status": "Verified",
      "timestamp": DateTime.now().subtract(const Duration(days: 3)),
      "thumbnail":
          "https://images.unsplash.com/photo-1634746421511-dcf0d73e199e",
      "thumbnailLabel": "Paper waste and cardboard boxes stacked for recycling",
      "adminNote": null,
    },
    {
      "id": 5,
      "type": "earning",
      "amount": 25,
      "status": "Rejected",
      "timestamp": DateTime.now().subtract(const Duration(days: 4)),
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1d752cdfe-1764260647254.png",
      "thumbnailLabel": "Mixed waste in a garbage bag",
      "adminNote":
          "Image quality too low. Please ensure clear, well-lit photos of waste items.",
    },
    {
      "id": 6,
      "type": "withdrawal",
      "amount": 500,
      "status": "Completed",
      "timestamp": DateTime.now().subtract(const Duration(days: 7)),
      "requestId": "WD20251120002",
      "bankDetails": "XXXX-XXXX-1234",
      "adminNote": null,
    },
    {
      "id": 7,
      "type": "earning",
      "amount": 40,
      "status": "Verified",
      "timestamp": DateTime.now().subtract(const Duration(days: 10)),
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_19960dd07-1764260643347.png",
      "thumbnailLabel": "Electronic waste including old phones and cables",
      "adminNote": null,
    },
    {
      "id": 8,
      "type": "earning",
      "amount": 35,
      "status": "Verified",
      "timestamp": DateTime.now().subtract(const Duration(days: 15)),
      "thumbnail":
          "https://images.unsplash.com/photo-1666467126065-350247a9de50",
      "thumbnailLabel": "Glass bottles and jars ready for recycling",
      "adminNote": null,
    },
    {
      "id": 9,
      "type": "bonus",
      "amount": 50,
      "status": "Completed",
      "timestamp": DateTime.now().subtract(const Duration(days: 20)),
      "adminNote": "Referral bonus for inviting a friend",
    },
    {
      "id": 10,
      "type": "earning",
      "amount": 45,
      "status": "Verified",
      "timestamp": DateTime.now().subtract(const Duration(days: 25)),
      "thumbnail":
          "https://images.unsplash.com/photo-1709630999194-b2adb786d252",
      "thumbnailLabel": "Organic waste in compost bin",
      "adminNote": null,
    },
  ];

  List<Map<String, dynamic>> _filteredTransactions = [];
  final int _currentBalance = 1250;

  @override
  void initState() {
    super.initState();
    _filterTransactions();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!_isLoadingMore &&
          _filteredTransactions.length < _allTransactions.length) {
        _loadMoreTransactions();
      }
    }
  }

  void _filterTransactions() {
    setState(() {
      final now = DateTime.now();

      switch (_selectedFilter) {
        case 'This Month':
          _filteredTransactions = _allTransactions.where((transaction) {
            final timestamp = transaction['timestamp'] as DateTime;
            return timestamp.year == now.year && timestamp.month == now.month;
          }).toList();
          break;
        case 'Last 3 Months':
          final threeMonthsAgo = now.subtract(const Duration(days: 90));
          _filteredTransactions = _allTransactions.where((transaction) {
            final timestamp = transaction['timestamp'] as DateTime;
            return timestamp.isAfter(threeMonthsAgo);
          }).toList();
          break;
        case 'All Time':
          _filteredTransactions = List.from(_allTransactions);
          break;
      }
    });
  }

  Future<void> _loadMoreTransactions() async {
    setState(() => _isLoadingMore = true);

    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isLoadingMore = false);
  }

  Future<void> _refreshTransactions() async {
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
      _filterTransactions();
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Transactions updated'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  void _showTransactionDetails(Map<String, dynamic> transaction) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TransactionDetailsModal(transaction: transaction),
    );
  }

  void _showContextMenu(Map<String, dynamic> transaction) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'visibility',
                  color: theme.colorScheme.primary,
                  size: 6.w,
                ),
                title: const Text('View Details'),
                onTap: () {
                  Navigator.pop(context);
                  _showTransactionDetails(transaction);
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'share',
                  color: theme.colorScheme.primary,
                  size: 6.w,
                ),
                title: const Text('Share Receipt'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Share functionality will be implemented')),
                  );
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'flag',
                  color: theme.colorScheme.error,
                  size: 6.w,
                ),
                title: const Text('Report Issue'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Report functionality will be implemented')),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: theme.textTheme.bodyLarge?.color,
            size: 6.w,
          ),
        ),
        title: Text(
          'Transaction History',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => _buildSearchBottomSheet(context),
              );
            },
            icon: CustomIconWidget(
              iconName: 'search',
              color: theme.textTheme.bodyLarge?.color,
              size: 6.w,
            ),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Export PDF functionality will be implemented'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: CustomIconWidget(
              iconName: 'download',
              color: theme.textTheme.bodyLarge?.color,
              size: 6.w,
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshTransactions,
        child: _filteredTransactions.isEmpty
            ? const EmptyStateWidget()
            : CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        BalanceSummaryWidget(
                          coinBalance: _currentBalance,
                          rupeeEquivalent: _currentBalance / 100,
                        ),
                        DateFilterWidget(
                          selectedFilter: _selectedFilter,
                          onFilterChanged: (filter) {
                            setState(() => _selectedFilter = filter);
                            _filterTransactions();
                          },
                        ),
                        SizedBox(height: 1.h),
                      ],
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index >= _filteredTransactions.length) {
                          return _isLoadingMore
                              ? Container(
                                  padding: EdgeInsets.all(4.w),
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink();
                        }

                        final transaction = _filteredTransactions[index];
                        return TransactionListItemWidget(
                          transaction: transaction,
                          onTap: () => _showTransactionDetails(transaction),
                          onLongPress: () => _showContextMenu(transaction),
                        );
                      },
                      childCount: _filteredTransactions.length +
                          (_isLoadingMore ? 1 : 0),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(height: 2.h),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildSearchBottomSheet(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.all(4.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter Transactions',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 3.h),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search by type or date...',
              prefixIcon: Padding(
                padding: EdgeInsets.all(3.w),
                child: CustomIconWidget(
                  iconName: 'search',
                  color:
                      theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.5),
                  size: 6.w,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Transaction Type',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Wrap(
            spacing: 2.w,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: true,
                onSelected: (selected) {},
              ),
              FilterChip(
                label: const Text('Earnings'),
                selected: false,
                onSelected: (selected) {},
              ),
              FilterChip(
                label: const Text('Withdrawals'),
                selected: false,
                onSelected: (selected) {},
              ),
              FilterChip(
                label: const Text('Bonuses'),
                selected: false,
                onSelected: (selected) {},
              ),
            ],
          ),
          SizedBox(height: 3.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Apply Filters'),
            ),
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }
}
