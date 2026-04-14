import 'package:flutter/material.dart';
import '../theme.dart';

class StepIndicator extends StatelessWidget {
  final int currentStep; // 0 = pick up, 1 = deliver
  const StepIndicator({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Step(
          label: 'Pick up',
          active: currentStep == 0,
          done: currentStep > 0,
        ),
        _Line(done: currentStep > 0),
        _Step(label: 'Deliver', active: currentStep == 1, done: false),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  final String label;
  final bool active;
  final bool done;
  const _Step({required this.label, required this.active, required this.done});

  @override
  Widget build(BuildContext context) {
    final color = (active || done) ? kAccent : Colors.grey.shade300;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Icon(
            done ? Icons.check : Icons.circle,
            color: Colors.white,
            size: done ? 16 : 10,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: (active || done) ? kAccent : kTextSecondary,
          ),
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  final bool done;
  const _Line({required this.done});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 2,
      margin: const EdgeInsets.only(bottom: 16),
      color: done ? kAccent : Colors.grey.shade300,
    );
  }
}
