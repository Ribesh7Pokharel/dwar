import 'package:flutter/material.dart';
import '../theme.dart';

class FlowStep {
  final String eyebrow;
  final String title;
  final String description;
  final Widget content;

  const FlowStep({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.content,
  });
}

class FlowScaffold extends StatefulWidget {
  final String flowTitle;
  final List<FlowStep> steps;

  const FlowScaffold({super.key, required this.flowTitle, required this.steps});

  @override
  State<FlowScaffold> createState() => _FlowScaffoldState();
}

class _FlowScaffoldState extends State<FlowScaffold> {
  int index = 0;

  void _go(int delta) {
    setState(() {
      if (index == widget.steps.length - 1 && delta == 1) {
        index = 0; // restart
      } else {
        index = (index + delta).clamp(0, widget.steps.length - 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final step = widget.steps[index];
    final isLast = index == widget.steps.length - 1;

    return Scaffold(
      appBar: AppBar(title: Text(widget.flowTitle)),
      body: SafeArea(
        child: Column(
          children: [
            // step content card — this stands in for the "on-screen" app
            // moment being demoed (guard view, resident notification, etc).
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: Padding(
                  key: ValueKey(index),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  child: step.content,
                ),
              ),
            ),
            // narration + controls
            Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
              decoration: const BoxDecoration(
                color: AppColors.ink2,
                border: Border(top: BorderSide(color: AppColors.line)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(step.eyebrow, style: Theme.of(context).textTheme.labelSmall),
                  const SizedBox(height: 6),
                  Text(step.title, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(step.description, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 14),
                  Row(
                    children: List.generate(widget.steps.length, (i) {
                      final active = i == index;
                      return Container(
                        margin: const EdgeInsets.only(right: 8),
                        width: 26,
                        height: 4,
                        decoration: BoxDecoration(
                          color: active ? AppColors.marigold : AppColors.ink3,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: index == 0 ? null : () => _go(-1),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.line),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text('Back'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _go(1),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.marigold,
                            foregroundColor: AppColors.ink,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: Text(isLast ? 'Restart' : 'Next step'),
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
}

/// Small shared UI pieces used inside step content, styled to look like
/// real in-app moments (notification card, status badge, log row).

class MockPhoneStatusRow extends StatelessWidget {
  final String left;
  final String right;
  const MockPhoneStatusRow({super.key, required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(left, style: Theme.of(context).textTheme.labelSmall),
          Text(right, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}

class MockCard extends StatelessWidget {
  final Widget child;
  final Color? borderColor;
  const MockCard({super.key, required this.child, this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.ink2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor ?? AppColors.line),
      ),
      child: child,
    );
  }
}

class FieldRow extends StatelessWidget {
  final String label;
  final String value;
  const FieldRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 3),
          Text(value, style: const TextStyle(color: AppColors.paper, fontSize: 14.5)),
        ],
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  const StatusBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(color: color, fontSize: 11.5, fontFamily: 'Courier', letterSpacing: 0.4)),
        ],
      ),
    );
  }
}

class LogRow extends StatelessWidget {
  final String who;
  final String time;
  const LogRow({super.key, required this.who, required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.ink3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(who, style: const TextStyle(color: AppColors.paper, fontSize: 13, fontFamily: 'Courier')),
          Text(time, style: const TextStyle(color: AppColors.muted, fontSize: 12, fontFamily: 'Courier')),
        ],
      ),
    );
  }
}
