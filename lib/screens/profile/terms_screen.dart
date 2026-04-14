import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Terms & conditions',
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
        padding: const EdgeInsets.all(20),
        children: const [
          _TermsSection(
            '1. Rider Agreement',
            'By using the Corner Spot Rider app, you agree to deliver orders in a timely, professional, and safe manner. You are an independent contractor, not an employee of Corner Spot.',
          ),
          _TermsSection(
            '2. Earnings & Payouts',
            'Earnings are calculated per delivery based on distance, time, and applicable bonuses. Payouts are processed every Friday. Corner Spot reserves the right to adjust rates with 7 days notice.',
          ),
          _TermsSection(
            '3. Code of Conduct',
            'Riders must maintain a rating of 4.0 or above. Fraudulent activity, abuse of customers or staff, or misuse of the platform will result in immediate account suspension.',
          ),
          _TermsSection(
            '4. Vehicle & Insurance',
            'You are responsible for maintaining your vehicle in roadworthy condition and holding valid insurance. Corner Spot does not provide vehicle insurance.',
          ),
          _TermsSection(
            '5. Data & Privacy',
            'Your location data is collected while you are online to facilitate order matching and delivery tracking. This data is not sold to third parties.',
          ),
          _TermsSection(
            '6. Account Termination',
            'Corner Spot may terminate your rider account at any time for violation of these terms. You may also deactivate your account by contacting support.',
          ),
          SizedBox(height: 16),
          Text(
            'Last updated: April 2026',
            style: TextStyle(color: kTextSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _TermsSection extends StatelessWidget {
  final String title;
  final String body;
  const _TermsSection(this.title, this.body);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: const TextStyle(
              color: kTextSecondary,
              height: 1.6,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
