import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../theme.dart';
import '../../mock_data.dart';
import '../../providers/active_order_provider.dart';
import '../../widgets/map_placeholder.dart';
import '../../widgets/step_indicator.dart';

class ActiveDeliveryScreen extends StatelessWidget {
  const ActiveDeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderNotifier = context.watch<ActiveOrderNotifier>();
    final order = orderNotifier.order ?? mockIncomingOrder;
    final isPickUp = orderNotifier.step == DeliveryStep.pickUp;

    return Scaffold(
      body: Stack(
        children: [
          const MapPlaceholder(mode: MapMode.delivery),
          // Top status bar
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [kCardShadow],
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => context.go('/home'),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Center(
                      child: StepIndicator(currentStep: isPickUp ? 0 : 1),
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert),
                    onSelected: (v) {
                      if (v == 'report') context.push('/report-issue');
                    },
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: 'report',
                        child: Text('Report issue'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Bottom sheet
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,
                    color: Color(0x14000000),
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: isPickUp
                  ? _PickUpContent(order: order, orderNotifier: orderNotifier)
                  : _DropOffContent(order: order),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Pick-up content ──────────────────────────────────────────────────────────
class _PickUpContent extends StatelessWidget {
  final IncomingOrder order;
  final ActiveOrderNotifier orderNotifier;
  const _PickUpContent({required this.order, required this.orderNotifier});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'PICK UP ORDER FROM',
          style: TextStyle(
            color: kTextSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: kAccent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.store_outlined, color: kAccent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${order.restaurant}, ${order.restaurantArea}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const Text(
                    'Order ready for pickup',
                    style: TextStyle(color: kTextSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.phone_outlined, color: kAccent),
              onPressed: () {},
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Divider(),
        const SizedBox(height: 10),
        ...order.items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: kBackground,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      '${item.qty}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(item.name, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () => orderNotifier.advanceToDropOff(),
          child: const Text("I've picked up the order"),
        ),
      ],
    );
  }
}

// ── Drop-off content ─────────────────────────────────────────────────────────
class _DropOffContent extends StatelessWidget {
  final IncomingOrder order;
  const _DropOffContent({required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'DELIVER TO CUSTOMER',
          style: TextStyle(
            color: kTextSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: kNavy,
              child: Text(
                order.customerName.substring(0, 2).toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.customerName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    'Apt 4B, Valley Arcade, ${order.deliveryArea}',
                    style: const TextStyle(color: kTextSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.phone_outlined, color: kAccent),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.message_outlined, color: kNavy),
              onPressed: () {},
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Distance / ETA / Earnings row
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: kBackground,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _InfoChip(
                Icons.straighten,
                '${order.deliveryDistance} km',
                'Distance',
              ),
              Container(width: 1, height: 28, color: Colors.grey.shade300),
              _InfoChip(
                Icons.timer_outlined,
                '${order.deliveryMinutes} min',
                'ETA',
              ),
              Container(width: 1, height: 28, color: Colors.grey.shade300),
              _InfoChip(
                Icons.account_balance_wallet_outlined,
                'KES ${order.riderEarnings}',
                'Earnings',
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Navigate button — opens animated navigation sheet
        OutlinedButton.icon(
          onPressed: () => _openNavigation(context, order),
          icon: const Icon(Icons.navigation_outlined, color: kAccent),
          label: const Text(
            'Navigate to customer',
            style: TextStyle(color: kAccent),
          ),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 44),
            side: const BorderSide(color: kAccent),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            context.read<ActiveOrderNotifier>().completeOrder();
            context.go('/delivery-complete');
          },
          child: const Text('Mark as delivered'),
        ),
      ],
    );
  }

  void _openNavigation(BuildContext context, IncomingOrder order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _NavigationSheet(order: order),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _InfoChip(this.icon, this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: kAccent),
            const SizedBox(width: 4),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ],
        ),
        Text(
          label,
          style: const TextStyle(color: kTextSecondary, fontSize: 10),
        ),
      ],
    );
  }
}

// ── Navigation bottom sheet with animated rider dot ──────────────────────────
class _NavigationSheet extends StatefulWidget {
  final IncomingOrder order;
  const _NavigationSheet({required this.order});

  @override
  State<_NavigationSheet> createState() => _NavigationSheetState();
}

class _NavigationSheetState extends State<_NavigationSheet>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _riderPos;
  bool _navigating = false;

  // Mock turn-by-turn instructions
  static const _turns = [
    ('Turn right', 'onto Waiyaki Way', 'In 120 m'),
    ('Keep left', 'on Ngong Road', 'In 400 m'),
    ('Turn left', 'onto Valley Arcade', 'In 80 m'),
    ('Arrive', 'at destination on right', ''),
  ];

  int get _currentTurn {
    if (_riderPos.value < 0.3) return 0;
    if (_riderPos.value < 0.6) return 1;
    if (_riderPos.value < 0.9) return 2;
    return 3;
  }

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
    _riderPos = Tween<double>(
      begin: 0.05,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    _ctrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final turn = _turns[_currentTurn];

    return Container(
      height: MediaQuery.of(context).size.height * 0.88,
      decoration: const BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12, bottom: 4),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Status bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _navigating
                        ? kOnline.withValues(alpha: 0.1)
                        : kAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.navigation_outlined,
                        size: 14,
                        color: _navigating ? kOnline : kAccent,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _navigating ? 'Navigating…' : 'Route preview',
                        style: TextStyle(
                          color: _navigating ? kOnline : kAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Text(
                  '${order.deliveryDistance} km · ${order.deliveryMinutes} min',
                  style: const TextStyle(
                    color: kTextSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // Animated map
          Expanded(
            child: CustomPaint(
              painter: _NavMapPainter(riderProgress: _riderPos.value),
              child: Container(),
            ),
          ),
          // Turn-by-turn instruction (only when navigating)
          if (_navigating)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kNavy,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.turn_right,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${turn.$1} ${turn.$2}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                        if (turn.$3.isNotEmpty)
                          Text(
                            turn.$3,
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 11,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          // Destination card
          Container(
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: kNavy.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.location_on, color: kNavy, size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.customerName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        'Apt 4B, Valley Arcade, ${order.deliveryArea}',
                        style: const TextStyle(
                          color: kTextSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Action button
          Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              12,
              16,
              MediaQuery.of(context).padding.bottom + 16,
            ),
            child: _navigating
                ? OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      side: const BorderSide(color: kAccent),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Close navigation',
                      style: TextStyle(color: kAccent),
                    ),
                  )
                : ElevatedButton.icon(
                    onPressed: () {
                      setState(() => _navigating = true);
                      _ctrl.forward();
                    },
                    icon: const Icon(Icons.navigation_outlined, size: 18),
                    label: const Text('Start navigation'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Animated navigation map painter ─────────────────────────────────────────
class _NavMapPainter extends CustomPainter {
  final double riderProgress;
  const _NavMapPainter({required this.riderProgress});

  @override
  void paint(Canvas canvas, Size size) {
    // Background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFFE8EBF0),
    );

    // Grid
    final gridPaint = Paint()
      ..color = const Color(0xFFCAD0D6)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Roads (white)
    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(size.width * 0.25, 0),
      Offset(size.width * 0.25, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.38),
      Offset(size.width, size.height * 0.38),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.65, 0),
      Offset(size.width * 0.65, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.72),
      Offset(size.width, size.height * 0.72),
      roadPaint,
    );

    // Route path
    final pickupPt = Offset(size.width * 0.25, size.height * 0.18);
    final dropoffPt = Offset(size.width * 0.65, size.height * 0.78);

    final routePath = Path()
      ..moveTo(pickupPt.dx, pickupPt.dy)
      ..lineTo(pickupPt.dx, size.height * 0.38)
      ..lineTo(dropoffPt.dx, size.height * 0.38)
      ..lineTo(dropoffPt.dx, dropoffPt.dy);

    // Full route (faded)
    canvas.drawPath(
      routePath,
      Paint()
        ..color = kAccent.withValues(alpha: 0.2)
        ..strokeWidth = 6
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Travelled portion
    final metric = routePath.computeMetrics().first;
    final travelLen = metric.length * riderProgress;
    if (travelLen > 0) {
      canvas.drawPath(
        metric.extractPath(0, travelLen),
        Paint()
          ..color = kAccent
          ..strokeWidth = 6
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    // Pickup pin (grey — already collected)
    _drawPin(canvas, pickupPt, const Color(0xFF9E9E9E), 'Picked up ✓');

    // Dropoff pin (navy)
    _drawPin(canvas, dropoffPt, kNavy, 'Drop off');

    // Rider dot
    final tangent = metric.getTangentForOffset(
      travelLen.clamp(0, metric.length),
    );
    final riderPt = tangent?.position ?? pickupPt;

    // Pulse ring
    canvas.drawCircle(
      riderPt,
      16,
      Paint()..color = kAccent.withValues(alpha: 0.2),
    );
    // Dot
    canvas.drawCircle(riderPt, 9, Paint()..color = kAccent);
    canvas.drawCircle(
      riderPt,
      9,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
    // Bike icon hint
    canvas.drawCircle(riderPt, 4, Paint()..color = Colors.white);
  }

  void _drawPin(Canvas canvas, Offset pos, Color color, String label) {
    canvas.drawCircle(pos, 11, Paint()..color = color);
    canvas.drawCircle(
      pos,
      11,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    final tp = TextPainter(
      text: TextSpan(
        text: label,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w700,
          shadows: const [Shadow(color: Colors.white, blurRadius: 4)],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(pos.dx - tp.width / 2, pos.dy - 26));
  }

  @override
  bool shouldRepaint(covariant _NavMapPainter old) =>
      old.riderProgress != riderProgress;
}
