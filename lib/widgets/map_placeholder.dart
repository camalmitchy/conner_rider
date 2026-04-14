import 'package:flutter/material.dart';
import '../theme.dart';

enum MapMode { home, delivery }

class MapPlaceholder extends StatefulWidget {
  final MapMode mode;
  const MapPlaceholder({super.key, this.mode = MapMode.home});

  @override
  State<MapPlaceholder> createState() => _MapPlaceholderState();
}

class _MapPlaceholderState extends State<MapPlaceholder>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulse;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _scale = Tween<double>(
      begin: 1.0,
      end: 1.4,
    ).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          // Grid — static, isolated in its own repaint boundary
          RepaintBoundary(
            child: CustomPaint(painter: _GridPainter(), child: Container()),
          ),
          // Rider dot — only this layer repaints on animation tick
          Center(
            child: AnimatedBuilder(
              animation: _scale,
              builder: (_, child) => Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 48 * _scale.value,
                    height: 48 * _scale.value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kAccent.withValues(alpha: 0.2),
                    ),
                  ),
                  child!,
                ],
              ),
              // Solid dot is const — built once
              child: const SizedBox(
                width: 18,
                height: 18,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: kAccent,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Color(0x44E8593C), blurRadius: 8),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Delivery pins — static, isolated
          if (widget.mode == MapMode.delivery) ...[
            RepaintBoundary(child: CustomPaint(painter: _RoutePainter())),
            Positioned(
              top: 120,
              left: 80,
              child: _MapPin(label: 'Pick up', color: kAccent),
            ),
            Positioned(
              bottom: 140,
              right: 80,
              child: _MapPin(label: 'Drop off', color: kNavy),
            ),
          ],
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFFE8EBF0),
    );
    final paint = Paint()
      ..color = const Color(0xFFCAD0D6)
      ..strokeWidth = 1;
    const step = 48.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    // Slightly thicker "roads"
    final roadPaint = Paint()
      ..color = const Color(0xFFB8BFC8)
      ..strokeWidth = 2.5;
    canvas.drawLine(
      Offset(size.width * 0.3, 0),
      Offset(size.width * 0.3, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.7, 0),
      Offset(size.width * 0.7, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.35),
      Offset(size.width, size.height * 0.35),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.65),
      Offset(size.width, size.height * 0.65),
      roadPaint,
    );
  }

  @override
  bool shouldRepaint(_) => false;
}

class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kAccent.withValues(alpha: 0.6)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(80 + 12, 120 + 28)
      ..cubicTo(
        size.width * 0.3,
        size.height * 0.4,
        size.width * 0.6,
        size.height * 0.55,
        size.width - 80 - 12,
        size.height - 140 - 28,
      );

    for (final metric in path.computeMetrics()) {
      double dist = 0;
      while (dist < metric.length) {
        final end = (dist + 8.0).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(dist, end), paint);
        dist += 14.0;
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _MapPin extends StatelessWidget {
  final String label;
  final Color color;
  const _MapPin({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Icon(Icons.location_on, color: color, size: 28),
      ],
    );
  }
}
