import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int? _open;

  final _faqs = const [
    (
      'How do I accept an order?',
      'When you are online, a new order notification will appear as a full-screen modal with a 25-second countdown. Tap "Accept" to take the order or "Decline" to pass.',
    ),
    (
      'How do I navigate to the customer?',
      'After picking up the order, tap "Open in Maps" in the drop-off section. This will open Google Maps with the customer\'s address pre-loaded for turn-by-turn navigation.',
    ),
    (
      'When do I get paid?',
      'Earnings are paid every Friday to your linked M-Pesa or bank account. You can also request an early payout from the Earnings screen.',
    ),
    (
      'How is my rating calculated?',
      'Your rating is the average of all customer ratings over your last 100 deliveries. Ratings below 4.0 may affect your order priority.',
    ),
    (
      'What if the customer is not available?',
      'Wait at the delivery location for 5 minutes. If the customer is unreachable, use the Report Issue screen and select "Customer not found".',
    ),
    (
      'How do I update my vehicle details?',
      'Go to Profile → tap "Edit" next to your vehicle card. Update the details and save.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Help & support',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        backgroundColor: kBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Contact row
          Row(
            children: [
              Expanded(
                child: _ContactCard(
                  icon: Icons.chat_bubble_outline,
                  label: 'Live chat',
                  color: kAccent,
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ContactCard(
                  icon: Icons.phone_outlined,
                  label: 'Call support',
                  color: kNavy,
                  onTap: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Frequently asked questions',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ...List.generate(_faqs.length, (i) {
            final isOpen = _open == i;
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.circular(12),
                border: isOpen
                    ? Border.all(color: kAccent.withValues(alpha: 0.3))
                    : null,
                boxShadow: const [kCardShadow],
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => setState(() => _open = isOpen ? null : i),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _faqs[i].$1,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Icon(
                            isOpen
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: kTextSecondary,
                          ),
                        ],
                      ),
                      if (isOpen) ...[
                        const SizedBox(height: 10),
                        Text(
                          _faqs[i].$2,
                          style: const TextStyle(
                            color: kTextSecondary,
                            height: 1.5,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ContactCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: kSurface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [kCardShadow],
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
