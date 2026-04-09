import 'package:flutter/material.dart';
import 'main_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildCommonAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Total Balance Card ──────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFF4F47E5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Total Balance',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const Spacer(),
                      Icon(Icons.account_balance_wallet_outlined,
                          color: Colors.white.withValues(alpha: 0.7), size: 20),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '\$8,945.32',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Divider(color: Colors.white.withValues(alpha: 0.25), height: 1, thickness: 1),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Text(
                        'Savings: \$9,500',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const Spacer(),
                      const Text(
                        'Last 31 days: -\$300',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.arrow_forward,
                          color: Colors.white.withValues(alpha: 0.7), size: 14),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ── Quick Actions ───────────────────────────────────────────
            Row(
              children: const [
                Expanded(child: _QuickAction(icon: Icons.swap_horiz, label: 'Transfer')),
                SizedBox(width: 12),
                Expanded(child: _QuickAction(icon: Icons.account_balance, label: 'Pay Bills')),
                SizedBox(width: 12),
                Expanded(child: _QuickAction(icon: Icons.leaderboard, label: 'Invest')),
              ],
            ),

            const SizedBox(height: 30),

            // ── Recent Transactions header ──────────────────────────────
            Row(
              children: [
                const Text(
                  'Recent Transactions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'View All',
                    style: TextStyle(color: Color(0xFF4F47E5)),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            // ── Transaction list ────────────────────────────────────────
            const _TransactionItem(
              icon: Icons.play_arrow,
              iconColor: Color(0xFFEF4444),
              title: 'Netflix Subscription',
              subtitle: 'Entertainment · Today',
              amount: '-\$19.99',
              isExpense: true,
            ),
            const Divider(height: 1, color: Color(0xFFF3F4F6)),
            const _TransactionItem(
              icon: Icons.local_cafe_outlined,
              iconColor: Color(0xFFF97316),
              title: 'Coffee Shop',
              subtitle: 'Food & Drink · Today',
              amount: '-\$4.50',
              isExpense: true,
            ),
            const Divider(height: 1, color: Color(0xFFF3F4F6)),
            const _TransactionItem(
              icon: Icons.payments_outlined,
              iconColor: Color(0xFF16A34A),
              title: 'Salary Deposit',
              subtitle: 'Income · Yesterday',
              amount: '+\$3,000.00',
              isExpense: false,
            ),
            const Divider(height: 1, color: Color(0xFFF3F4F6)),
            const _TransactionItem(
              icon: Icons.shopping_cart_outlined,
              iconColor: Color(0xFF3B82F6),
              title: 'Grocery Store',
              subtitle: 'Shopping · Yesterday',
              amount: '-\$55.80',
              isExpense: true,
            ),
            const Divider(height: 1, color: Color(0xFFF3F4F6)),
            const _TransactionItem(
              icon: Icons.shopping_bag_outlined,
              iconColor: Color(0xFF8B5CF6),
              title: 'Amazon Purchase',
              subtitle: 'Shopping · 3 days ago',
              amount: '-\$120.45',
              isExpense: true,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Private helpers ──────────────────────────────────────────────────────────

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 6,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFEEF2FF),
            ),
            child: Icon(icon, color: const Color(0xFF4F47E5), size: 26),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
        ],
      ),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String amount;
  final bool isExpense;

  const _TransactionItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isExpense,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconColor.withValues(alpha: 0.12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: isExpense
                  ? const Color(0xFFDC2626)
                  : const Color(0xFF16A34A),
            ),
          ),
        ],
      ),
    );
  }
}
