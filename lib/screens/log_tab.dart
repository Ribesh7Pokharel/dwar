import 'package:flutter/material.dart';
import '../theme.dart';
import '../state/app_state.dart';
import '../widgets/shared.dart';

class LogTab extends StatelessWidget {
  const LogTab({super.key});

  String _fmtTime(DateTime t) {
    final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final m = t.minute.toString().padLeft(2, '0');
    final ampm = t.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $ampm';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Activity Log',
              style: TextStyle(
                  fontFamily: 'Georgia', fontWeight: FontWeight.w600))),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: appState,
          builder: (context, _) {
            final logs = [...appState.logs]
              ..sort((a, b) => b.time.compareTo(a.time));
            if (logs.isEmpty) {
              return const Center(
                child: Text(
                    'Nothing logged yet — try approving a visitor or checking in a guest.',
                    style: TextStyle(color: AppColors.mutedDim)),
              );
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
              children: [
                const Text(
                  'Every entry, kept automatically',
                  style: TextStyle(
                      fontFamily: 'Georgia',
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                      color: AppColors.paper),
                ),
                const SizedBox(height: 4),
                const Text(
                  'What the committee sees instead of a paper register.',
                  style: TextStyle(color: AppColors.muted, fontSize: 13),
                ),
                const SizedBox(height: 16),
                MockCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    children: logs
                        .map((l) => LogRow(
                              who: l.label,
                              detail: l.detail,
                              time: _fmtTime(l.time),
                              icon: l.kind == 'visitor'
                                  ? Icons.person_outline
                                  : Icons.luggage_outlined,
                            ))
                        .toList(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
