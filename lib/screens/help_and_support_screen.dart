import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';

class HelpAndSupportScreen extends StatefulWidget {
  const HelpAndSupportScreen({super.key});

  static const routeName = '/help';

  @override
  State<HelpAndSupportScreen> createState() => _HelpAndSupportScreenState();
}

class _HelpAndSupportScreenState extends State<HelpAndSupportScreen> {
  static const _mint = Color(0xFF00E676);
  static const _muted = Color(0xFF8994A6);
  static const _inputSurface = Color(0xFF1F2633);

  final _searchController = TextEditingController();
  String _searchQuery = '';

  late final List<FAQCategory> _categories;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text.toLowerCase());
    });
    _initializeCategories();
  }

  void _initializeCategories() {
    _categories = [
      FAQCategory(
        title: context.tr('help.category_transactions'),
        icon: Icons.swap_horiz_rounded,
        items: [
          FAQItem(
            question: context.tr('help.faq_exchange_how_title'),
            answer: context.tr('help.faq_exchange_how_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_exchange_rate_title'),
            answer: context.tr('help.faq_exchange_rate_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_exchange_limit_title'),
            answer: context.tr('help.faq_exchange_limit_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_exchange_fee_title'),
            answer: context.tr('help.faq_exchange_fee_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_exchange_failed_title'),
            answer: context.tr('help.faq_exchange_failed_body'),
          ),
        ],
      ),
      FAQCategory(
        title: context.tr('help.category_deposits'),
        icon: Icons.account_balance_wallet_rounded,
        items: [
          FAQItem(
            question: context.tr('help.faq_deposit_how_title'),
            answer: context.tr('help.faq_deposit_how_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_wallet_secure_title'),
            answer: context.tr('help.faq_wallet_secure_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_deposit_alert_title'),
            answer: context.tr('help.faq_deposit_alert_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_wallet_withdraw_title'),
            answer: context.tr('help.faq_wallet_withdraw_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_wallet_balance_title'),
            answer: context.tr('help.faq_wallet_balance_body'),
          ),
        ],
      ),
      FAQCategory(
        title: context.tr('help.category_account'),
        icon: Icons.help_rounded,
        items: [
          FAQItem(
            question: context.tr('help.faq_account_login_title'),
            answer: context.tr('help.faq_account_login_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_account_pin_title'),
            answer: context.tr('help.faq_account_pin_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_account_verify_title'),
            answer: context.tr('help.faq_account_verify_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_account_delete_title'),
            answer: context.tr('help.faq_account_delete_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_app_crash_title'),
            answer: context.tr('help.faq_app_crash_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_connection_title'),
            answer: context.tr('help.faq_connection_body'),
          ),
          FAQItem(
            question: context.tr('help.faq_rate_limit_title'),
            answer: context.tr('help.faq_rate_limit_body'),
          ),
        ],
      ),
    ];
  }

  List<FAQCategory> _getFilteredCategories() {
    if (_searchQuery.isEmpty) return _categories;

    return _categories
        .map((category) => FAQCategory(
              title: category.title,
              icon: category.icon,
              items: category.items
                  .where((item) =>
                      item.question.toLowerCase().contains(_searchQuery) ||
                      item.answer.toLowerCase().contains(_searchQuery))
                  .toList(),
            ))
        .where((category) => category.items.isNotEmpty)
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredCategories = _getFilteredCategories();
    final hasResults = filteredCategories.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('help.title')),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: context.tr('help.search_placeholder'),
                  prefixIcon: const Icon(Icons.search_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: _inputSurface,
                ),
              ),
            ),
            // FAQ Content
            Expanded(
              child: !hasResults
                  ? _buildNoResults()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filteredCategories.length,
                      itemBuilder: (context, index) => _buildCategorySection(
                        filteredCategories[index],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 56,
            color: _muted.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            context.tr('help.no_results'),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.tr('help.no_results_desc'),
            style: TextStyle(
              color: _muted,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(FAQCategory category) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Icon(
                  category.icon,
                  color: _mint,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    category.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...category.items
              .map((item) => _buildFAQItem(item)),
        ],
      ),
    );
  }

  Widget _buildFAQItem(FAQItem item) {
    return _FAQAccordionTile(item: item);
  }
}

/// Data model for FAQ Category
class FAQCategory {
  final String title;
  final IconData icon;
  final List<FAQItem> items;

  FAQCategory({
    required this.title,
    required this.icon,
    required this.items,
  });
}

/// Data model for FAQ Item
class FAQItem {
  final String question;
  final String answer;

  FAQItem({
    required this.question,
    required this.answer,
  });
}

/// Expandable accordion tile for FAQ items
class _FAQAccordionTile extends StatefulWidget {
  final FAQItem item;

  const _FAQAccordionTile({required this.item});

  @override
  State<_FAQAccordionTile> createState() => _FAQAccordionTileState();
}

class _FAQAccordionTileState extends State<_FAQAccordionTile>
    with SingleTickerProviderStateMixin {
  static const _mint = Color(0xFF00E676);
  static const _surface = Color(0xFF161B26);
  static const _inputSurface = Color(0xFF1F2633);
  static const _muted = Color(0xFF8994A6);

  late AnimationController _expandController;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _expandController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _expandController.dispose();
    super.dispose();
  }

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _expandController.forward();
      } else {
        _expandController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _toggleExpand,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              color: _inputSurface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isExpanded
                    ? _mint.withValues(alpha: 0.3)
                    : Colors.transparent,
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.item.question,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      RotationTransition(
                        turns: Tween<double>(begin: 0, end: 0.5)
                            .animate(_expandController),
                        child: Icon(
                          Icons.expand_more_rounded,
                          color: _mint,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: _isExpanded
                      ? Container(
                          color: _surface.withValues(alpha: 0.5),
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: Text(
                            widget.item.answer,
                            style: TextStyle(
                              fontSize: 14,
                              color: _muted.withValues(alpha: 0.9),
                              height: 1.6,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
