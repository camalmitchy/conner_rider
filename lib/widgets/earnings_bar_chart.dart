import 'package:flutter/material.dart';
import '../mock_data.dart';
import '../theme.dart';

class EarningsBarChart extends StatelessWidget {
  final List<DayEarnings> data;
  final int highlightIndex;
  const EarningsBarChart({
    super.key,
    required this.data,
    required this.highlightIndex,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _BarChartPainter(data: data, highlightIndex: highlightIndex),
          isComplex: true,
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _BarChartPainter extends CustomPainter {
  final List<DayEarnings> data;
  final int highlightIndex;
  const _BarChartPainter({required this.data, required this.highlightIndex});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final maxVal = data
        .map((d) => d.amount)
        .reduce((a, b) => a > b ? a : b)
        .toDouble();
    const topPad = 16.0;
    const bottomPad = 28.0;
    const labelH = 16.0;
    final chartH = size.height - topPad - bottomPad - labelH;
    final barW = (size.width / data.length) * 0.5;
    final gap = (size.width / data.length) * 0.5;

    final barPaint = Paint()
      ..color = kAccent.withValues(alpha: 0.7)
      ..style = PaintingStyle.fill;
    final highlightPaint = Paint()
      ..color = kAccent
      ..style = PaintingStyle.fill;
    final labelStyle = const TextStyle(
      color: kTextSecondary,
      fontSize: 10,
      fontFamily: 'Inter',
    );
    final amtStyle = const TextStyle(
      color: kAccent,
      fontSize: 9,
      fontFamily: 'Inter',
      fontWeight: FontWeight.w600,
    );

    for (var i = 0; i < data.length; i++) {
      final d = data[i];
      final x = i * (barW + gap) + gap / 2;
      final barH = maxVal > 0 ? (d.amount / maxVal) * chartH : 0.0;
      final top = topPad + chartH - barH;

      final rRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, top, barW, barH),
        const Radius.circular(4),
      );
      canvas.drawRRect(rRect, i == highlightIndex ? highlightPaint : barPaint);

      // Day label
      _drawText(
        canvas,
        d.day,
        x + barW / 2,
        size.height - labelH,
        labelStyle,
        center: true,
      );

      // Amount on top of bar
      if (d.amount > 0) {
        _drawText(
          canvas,
          '${d.amount}',
          x + barW / 2,
          top - 14,
          amtStyle,
          center: true,
        );
      }
    }

    // Y-axis line
    final axisPaint = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 1;
    canvas.drawLine(Offset(0, topPad), Offset(0, topPad + chartH), axisPaint);
  }

  void _drawText(
    Canvas canvas,
    String text,
    double x,
    double y,
    TextStyle style, {
    bool center = false,
  }) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(center ? x - tp.width / 2 : x, y));
  }

  @override
  bool shouldRepaint(covariant _BarChartPainter old) =>
      old.data != data || old.highlightIndex != highlightIndex;
}
