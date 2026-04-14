import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/signin_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/home/incoming_order_screen.dart';
import 'screens/delivery/active_delivery_screen.dart';
import 'screens/delivery/delivery_complete_screen.dart';
import 'screens/delivery/trip_summary_screen.dart';
import 'screens/orders/orders_screen.dart';
import 'screens/earnings/earnings_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/profile/issue_report_screen.dart';
import 'screens/profile/notifications_screen.dart';
import 'screens/profile/bank_details_screen.dart';
import 'screens/profile/notification_prefs_screen.dart';
import 'screens/profile/help_screen.dart';
import 'screens/profile/terms_screen.dart';
import 'screens/profile/documents_screen.dart';
import 'widgets/bottom_nav_bar.dart';

// Slide-up for modal screens
CustomTransitionPage<void> _slide(BuildContext c, GoRouterState s, Widget w) =>
    CustomTransitionPage<void>(
      key: s.pageKey,
      child: w,
      transitionDuration: const Duration(milliseconds: 220),
      reverseTransitionDuration: const Duration(milliseconds: 180),
      transitionsBuilder: (_, anim, _, child) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
        child: child,
      ),
    );

// Fade for standard push
CustomTransitionPage<void> _fade(BuildContext c, GoRouterState s, Widget w) =>
    CustomTransitionPage<void>(
      key: s.pageKey,
      child: w,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
      transitionsBuilder: (_, anim, _, child) => FadeTransition(
        opacity: CurvedAnimation(parent: anim, curve: Curves.easeIn),
        child: child,
      ),
    );

// No animation for tab switches
NoTransitionPage<void> _instant(BuildContext c, GoRouterState s, Widget w) =>
    NoTransitionPage<void>(key: s.pageKey, child: w);

final router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      pageBuilder: (c, s) => _instant(c, s, const SplashScreen()),
    ),
    GoRoute(
      path: '/signin',
      pageBuilder: (c, s) => _fade(c, s, const SignInScreen()),
    ),
    GoRoute(
      path: '/otp',
      pageBuilder: (c, s) => _fade(c, s, const OtpScreen()),
    ),
    GoRoute(
      path: '/incoming-order',
      pageBuilder: (c, s) => _slide(c, s, const IncomingOrderScreen()),
    ),
    GoRoute(
      path: '/active-delivery',
      pageBuilder: (c, s) => _fade(c, s, const ActiveDeliveryScreen()),
    ),
    GoRoute(
      path: '/delivery-complete',
      pageBuilder: (c, s) => _fade(c, s, const DeliveryCompleteScreen()),
    ),
    GoRoute(
      path: '/trip-summary',
      pageBuilder: (c, s) => _fade(c, s, const TripSummaryScreen()),
    ),
    GoRoute(
      path: '/report-issue',
      pageBuilder: (c, s) => _slide(c, s, const IssueReportScreen()),
    ),
    GoRoute(
      path: '/notifications',
      pageBuilder: (c, s) => _fade(c, s, const NotificationsScreen()),
    ),
    GoRoute(
      path: '/bank-details',
      pageBuilder: (c, s) => _fade(c, s, const BankDetailsScreen()),
    ),
    GoRoute(
      path: '/notification-prefs',
      pageBuilder: (c, s) => _fade(c, s, const NotificationPrefsScreen()),
    ),
    GoRoute(
      path: '/help',
      pageBuilder: (c, s) => _fade(c, s, const HelpScreen()),
    ),
    GoRoute(
      path: '/terms',
      pageBuilder: (c, s) => _fade(c, s, const TermsScreen()),
    ),
    GoRoute(
      path: '/documents',
      pageBuilder: (c, s) => _fade(c, s, const DocumentsScreen()),
    ),
    ShellRoute(
      builder: (context, state, child) =>
          RiderShell(location: state.uri.toString(), child: child),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (c, s) => _instant(c, s, const HomeScreen()),
        ),
        GoRoute(
          path: '/orders',
          pageBuilder: (c, s) => _instant(c, s, const OrdersScreen()),
        ),
        GoRoute(
          path: '/earnings',
          pageBuilder: (c, s) => _instant(c, s, const EarningsScreen()),
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (c, s) => _instant(c, s, const ProfileScreen()),
        ),
      ],
    ),
  ],
);
