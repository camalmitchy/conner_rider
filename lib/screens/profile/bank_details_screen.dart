import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme.dart';

class BankDetailsScreen extends StatefulWidget {
  const BankDetailsScreen({super.key});

  @override
  State<BankDetailsScreen> createState() => _BankDetailsScreenState();
}

class _BankDetailsScreenState extends State<BankDetailsScreen> {
  int _selected = 0; // 0=M-Pesa, 1=Bank

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Payout details',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        backgroundColor: kBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kOnline.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: kOnline, size: 18),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Earnings are paid every Friday to your linked account.',
                      style: TextStyle(color: kOnline, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Payout method',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            _MethodCard(
              selected: _selected == 0,
              onTap: () => setState(() => _selected = 0),
              icon: Icons.phone_android,
              color: const Color(0xFF00A651),
              title: 'M-Pesa',
              subtitle: '+254 712 345 678',
            ),
            const SizedBox(height: 8),
            _MethodCard(
              selected: _selected == 1,
              onTap: () => setState(() => _selected = 1),
              icon: Icons.account_balance_outlined,
              color: kNavy,
              title: 'Bank account',
              subtitle: 'Equity Bank — •••• 4821',
            ),
            const SizedBox(height: 24),
            if (_selected == 0) ...[
              Text(
                'M-Pesa number',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: kSurface,
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('🇰🇪', style: TextStyle(fontSize: 18)),
                        SizedBox(width: 6),
                        Text(
                          '+254',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      initialValue: '712 345 678',
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone number',
                      ),
                    ),
                  ),
                ],
              ),
            ] else ...[
              Text(
                'Bank details',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              TextFormField(
                initialValue: 'Equity Bank',
                decoration: const InputDecoration(labelText: 'Bank name'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: '0123456789',
                decoration: const InputDecoration(labelText: 'Account number'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: 'James Mwangi',
                decoration: const InputDecoration(labelText: 'Account name'),
              ),
            ],
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                context.pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Payout details updated'),
                    backgroundColor: kOnline,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              child: const Text('Save changes'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  const _MethodCard({
    required this.selected,
    required this.onTap,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? kAccent : Colors.grey.shade200,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: const [kCardShadow],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: kTextSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
            if (selected)
              Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: kAccent,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 14),
              )
            else
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade400),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
