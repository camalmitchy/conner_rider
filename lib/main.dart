import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/rider_status_provider.dart';
import 'providers/active_order_provider.dart';
import 'router.dart';
import 'theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Lock to portrait — avoids layout recalculation on rotation
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  // Status bar style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RiderStatusNotifier()),
        ChangeNotifierProvider(create: (_) => ActiveOrderNotifier()),
      ],
      child: const CornerRiderApp(),
    ),
  );
}

class CornerRiderApp extends StatelessWidget {
  const CornerRiderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Corner Spot Rider',
      theme: riderTheme, // pre-built — not rebuilt on every call
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      // Disable debug performance overlays in release
      showPerformanceOverlay: false,
    );
  }
}
