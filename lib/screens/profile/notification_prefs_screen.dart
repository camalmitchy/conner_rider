import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme.dart';

class NotificationPrefsScreen extends StatefulWidget {
  const NotificationPrefsScreen({super.key});

  @override
  State<NotificationPrefsScreen> createState() =>
      _NotificationPrefsScreenState();
}

class _NotificationPrefsScreenState extends State<NotificationPrefsScreen> {
  bool _newOrders = true;
  bool _earnings = true;
  bool _ratings = true;
  bool _promotions = false;
  bool _systemAlerts = true;
  bool _sound = true;
  bool _vibration = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notification preferences',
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
          _SectionLabel('Order notifications'),
          _Toggle(
            'New order requests',
            'Get notified when a new order is available',
            _newOrders,
            (v) => setState(() => _newOrders = v),
          ),
          _Toggle(
            'System alerts',
            'App updates and important notices',
            _systemAlerts,
            (v) => setState(() => _systemAlerts = v),
          ),
          _SectionLabel('Earnings'),
          _Toggle(
            'Earnings updates',
            'Payout confirmations and bonuses',
            _earnings,
            (v) => setState(() => _earnings = v),
          ),
          _Toggle(
            'Promotions',
            'Bonus opportunities and surge alerts',
            _promotions,
            (v) => setState(() => _promotions = v),
          ),
          _SectionLabel('Feedback'),
          _Toggle(
            'Rating updates',
            'When a customer rates your delivery',
            _ratings,
            (v) => setState(() => _ratings = v),
          ),
          _SectionLabel('Device'),
          _Toggle(
            'Sound',
            'Play sound for notifications',
            _sound,
            (v) => setState(() => _sound = v),
          ),
          _Toggle(
            'Vibration',
            'Vibrate for notifications',
            _vibration,
            (v) => setState(() => _vibration = v),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              context.pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Preferences saved'),
                  backgroundColor: kOnline,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            },
            child: const Text('Save preferences'),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String title;
  const _SectionLabel(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 16, 0, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: kTextSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _Toggle(this.title, this.subtitle, this.value, this.onChanged);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [kCardShadow],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: kTextSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged, activeThumbColor: kAccent),
        ],
      ),
    );
  }
}
