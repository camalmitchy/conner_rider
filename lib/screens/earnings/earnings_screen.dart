import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../mock_data.dart';
import '../../widgets/earnings_bar_chart.dart';

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  int _filterIdx = 1; // 0=Daily, 1=Weekly, 2=Monthly
  static const _filters = ['Daily', 'Weekly', 'Monthly'];

  // Thursday = index 3 in week, index 3 in daily (3PM slot), week 3 in month
  static const _todayIdx = 3;

  // ── Data per tab ──────────────────────────────────────────────────────────
  List<DayEarnings> get _chartData {
    switch (_filterIdx) {
      case 0:
        return mockDailyEarnings;
      case 2:
        return mockMonthEarnings;
      default:
        return mockWeekEarnings;
    }
  }

  List<DayEarnings> get _breakdownData {
    switch (_filterIdx) {
      case 0:
        return mockDailyEarnings.where((d) => d.trips > 0).toList();
      case 2:
        return mockMonthEarnings;
      default:
        return mockWeekEarnings;
    }
  }

  int get _highlightIdx {
    switch (_filterIdx) {
      case 0:
        return 3; // 3PM slot
      case 2:
        return 3; // Week 4
      default:
        return _todayIdx;
    }
  }

  int get _total => _chartData.fold(0, (s, d) => s + d.amount);
  int get _trips => _chartData.fold(0, (s, d) => s + d.trips);

  String get _periodLabel {
    switch (_filterIdx) {
      case 0:
        return 'Today';
      case 2:
        return 'This month';
      default:
        return 'This week';
    }
  }

  String get _chartTitle {
    switch (_filterIdx) {
      case 0:
        return 'Today\'s activity';
      case 2:
        return 'Monthly overview';
      default:
        return 'Weekly overview';
    }
  }

  String get _bestLabel {
    switch (_filterIdx) {
      case 0:
        return 'Best slot';
      case 2:
        return 'Best week';
      default:
        return 'Best day';
    }
  }

  String get _bestValue {
    if (_chartData.isEmpty) return 'KES 0';
    final best = _chartData.reduce((a, b) => a.amount > b.amount ? a : b);
    return 'KES ${best.amount}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: Text('Earnings', style: Theme.of(context).textTheme.titleLarge),
        backgroundColor: kBackground,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Hero card ──────────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1A1A2E), Color(0xFF252545)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total earnings',
                    style: const TextStyle(color: Colors.white60, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      'KES $_total',
                      key: ValueKey('$_filterIdx-$_total'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                        fontSize: 36,
                      ),
                    ),
                  ),
                  Text(
                    _periodLabel,
                    style: const TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _HeroStat('Trips', '$_trips'),
                      _HeroStat(
                        'Avg/trip',
                        _trips > 0 ? 'KES ${(_total / _trips).round()}' : '—',
                      ),
                      _HeroStat(_bestLabel, _bestValue),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Filter tabs ────────────────────────────────────────────
            Row(
              children: List.generate(
                _filters.length,
                (i) => GestureDetector(
                  onTap: () => setState(() => _filterIdx = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: _filterIdx == i ? kAccent : kSurface,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [kCardShadow],
                    ),
                    child: Text(
                      _filters[i],
                      style: TextStyle(
                        color: _filterIdx == i ? Colors.white : kTextSecondary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Bar chart ──────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [kCardShadow],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _chartTitle,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 16),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: EarningsBarChart(
                      key: ValueKey(_filterIdx),
                      data: _chartData,
                      highlightIndex: _highlightIdx,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Breakdown list ─────────────────────────────────────────
            Text(
              _filterIdx == 0
                  ? 'Active slots'
                  : _filterIdx == 2
                  ? 'Weekly breakdown'
                  : 'Daily breakdown',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 12),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Column(
                key: ValueKey(_filterIdx),
                children: _breakdownData
                    .map(
                      (d) => GestureDetector(
                        onTap: () => _showDetail(context, d),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: kSurface,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [kCardShadow],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: kAccent.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    d.day,
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 11,
                                      color: kAccent,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${d.trips} trip${d.trips == 1 ? '' : 's'}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                    Text(
                                      'KES ${d.amount}',
                                      style: const TextStyle(
                                        color: kAccent,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Mini progress bar
                              SizedBox(
                                width: 60,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: LinearProgressIndicator(
                                        value: _total > 0
                                            ? d.amount / _total
                                            : 0,
                                        backgroundColor: Colors.grey.shade200,
                                        valueColor:
                                            const AlwaysStoppedAnimation<Color>(
                                              kAccent,
                                            ),
                                        minHeight: 6,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      _total > 0
                                          ? '${(d.amount / _total * 100).round()}%'
                                          : '0%',
                                      style: const TextStyle(
                                        color: kTextSecondary,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.chevron_right,
                                color: kTextSecondary,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 20),

            // ── Payout section ─────────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [kCardShadow],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Payout', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Next payout',
                              style: TextStyle(
                                color: kTextSecondary,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              'Friday, 11 Apr 2026',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              'KES 4,850',
                              style: TextStyle(
                                color: kAccent,
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: kAccent),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Early payout',
                          style: TextStyle(color: kAccent, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetail(BuildContext context, DayEarnings d) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: kSurface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '${d.day} — ${d.trips} trip${d.trips == 1 ? '' : 's'}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'KES ${d.amount} earned',
              style: const TextStyle(
                color: kAccent,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(
              d.trips > 4 ? 4 : d.trips,
              (i) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: kAccent.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.two_wheeler,
                        size: 18,
                        color: kAccent,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Trip ${i + 1} — Westlands → Kilimani',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '${14 + i * 4} min · ${(1.8 + i * 0.4).toStringAsFixed(1)} km',
                            style: const TextStyle(
                              color: kTextSecondary,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'KES ${d.trips > 0 ? (d.amount / d.trips).round() : 0}',
                      style: const TextStyle(
                        color: kAccent,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (d.trips > 4)
              Text(
                '+${d.trips - 4} more trips',
                style: const TextStyle(color: kTextSecondary, fontSize: 12),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String label;
  final String value;
  const _HeroStat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white60, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
