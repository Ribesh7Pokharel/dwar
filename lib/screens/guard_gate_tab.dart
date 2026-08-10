import 'package:flutter/material.dart';
import '../theme.dart';
import '../state/app_state.dart';
import '../widgets/shared.dart';

class GuardGateTab extends StatefulWidget {
  const GuardGateTab({super.key});

  @override
  State<GuardGateTab> createState() => _GuardGateTabState();
}

class _GuardGateTabState extends State<GuardGateTab> {
  int role = 0; // 0 = Guard, 1 = Resident
  final nameCtrl = TextEditingController();
  String purpose = AppState.purposes.first;
  String unit = AppState.units.first;
  String residentUnit = '4B';

  @override
  void dispose() {
    nameCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (nameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter a visitor name first')));
      return;
    }
    appState.addVisitorRequest(
        name: nameCtrl.text.trim(), purpose: purpose, unit: unit);
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Sent to resident of $unit for approval')));
    nameCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('The Guard Gate',
            style:
                TextStyle(fontFamily: 'Georgia', fontWeight: FontWeight.w600)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
          children: [
            RoleSwitch(
                options: const ['Guard', 'Resident'],
                selected: role,
                onChanged: (i) => setState(() => role = i)),
            const SizedBox(height: 18),
            if (role == 0) _guardView() else _residentView(),
          ],
        ),
      ),
    );
  }

  Widget _guardView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Log a visitor',
            style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: AppColors.paper)),
        const SizedBox(height: 4),
        const Text('Fill this in like a guard would at the gate.',
            style: TextStyle(color: AppColors.muted, fontSize: 13)),
        const SizedBox(height: 16),
        DwarField(
            label: 'Visitor name',
            controller: nameCtrl,
            hint: 'e.g. Suman Rai'),
        DwarDropdown(
            label: 'Purpose',
            value: purpose,
            options: AppState.purposes,
            onChanged: (v) => setState(() => purpose = v!)),
        DwarDropdown(
            label: 'Visiting unit',
            value: unit,
            options: AppState.units,
            onChanged: (v) => setState(() => unit = v!)),
        const SizedBox(height: 4),
        PrimaryButton(label: 'Send for approval', onPressed: _submit),
        const SizedBox(height: 28),
        const Text('Requests you\'ve sent',
            style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppColors.paper)),
        const SizedBox(height: 10),
        ListenableBuilder(
          listenable: appState,
          builder: (context, _) {
            if (appState.visitorRequests.isEmpty) {
              return const Text('Nothing logged yet.',
                  style: TextStyle(color: AppColors.mutedDim, fontSize: 13));
            }
            return Column(
              children: appState.visitorRequests.map((r) {
                final color = r.status == 'approved'
                    ? AppColors.sage
                    : (r.status == 'denied'
                        ? AppColors.terracotta
                        : AppColors.marigold);
                return MockCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${r.name}',
                                style: const TextStyle(
                                    color: AppColors.paper,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14)),
                            Text('${r.purpose} · Unit ${r.unit}',
                                style: const TextStyle(
                                    color: AppColors.muted, fontSize: 12)),
                          ],
                        ),
                      ),
                      StatusBadge(label: r.status.toUpperCase(), color: color),
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _residentView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Approve at the door',
            style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: AppColors.paper)),
        const SizedBox(height: 4),
        const Text('Switch which unit you\'re viewing as.',
            style: TextStyle(color: AppColors.muted, fontSize: 13)),
        const SizedBox(height: 14),
        DwarDropdown(
            label: 'Viewing as unit',
            value: residentUnit,
            options: AppState.units,
            onChanged: (v) => setState(() => residentUnit = v!)),
        const SizedBox(height: 8),
        ListenableBuilder(
          listenable: appState,
          builder: (context, _) {
            final pending = appState.visitorRequests
                .where((r) => r.unit == residentUnit && r.status == 'pending')
                .toList();
            final resolved = appState.visitorRequests
                .where((r) => r.unit == residentUnit && r.status != 'pending')
                .toList();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (pending.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('No pending requests for this unit.',
                        style:
                            TextStyle(color: AppColors.mutedDim, fontSize: 13)),
                  ),
                ...pending.map((r) => MockCard(
                      borderColor: AppColors.marigoldDeep,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('GATE 1 · GUARD REQUEST',
                              style: TextStyle(
                                  color: AppColors.marigold,
                                  fontFamily: 'Courier',
                                  fontSize: 10.5)),
                          const SizedBox(height: 6),
                          Text(
                              '${r.name} is at the gate for you — ${r.purpose}. Let them in?',
                              style: const TextStyle(
                                  color: AppColors.paper,
                                  fontSize: 14,
                                  height: 1.4)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () =>
                                      appState.decideVisitor(r.id, false),
                                  style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                          color: AppColors.terracotta)),
                                  child: const Text('Deny',
                                      style: TextStyle(
                                          color: AppColors.terracotta)),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () =>
                                      appState.decideVisitor(r.id, true),
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.sage,
                                      foregroundColor: AppColors.ink),
                                  child: const Text('Approve'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )),
                if (resolved.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text('Earlier today',
                      style: TextStyle(
                          fontFamily: 'Courier',
                          color: AppColors.mutedDim,
                          fontSize: 11)),
                  const SizedBox(height: 8),
                  ...resolved.map((r) => MockCard(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        child: Row(
                          children: [
                            Expanded(
                                child: Text(r.name,
                                    style: const TextStyle(
                                        color: AppColors.paper,
                                        fontSize: 13.5))),
                            StatusBadge(
                              label: r.status.toUpperCase(),
                              color: r.status == 'approved'
                                  ? AppColors.sage
                                  : AppColors.terracotta,
                            ),
                          ],
                        ),
                      )),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}
