import 'package:flutter/material.dart';
import '../theme.dart';
import '../state/app_state.dart';
import '../widgets/shared.dart';

class GuestGateTab extends StatefulWidget {
  const GuestGateTab({super.key});

  @override
  State<GuestGateTab> createState() => _GuestGateTabState();
}

class _GuestGateTabState extends State<GuestGateTab> {
  int role = 0; // 0 = Host, 1 = Guard
  final guestCtrl = TextEditingController(text: '');
  final hostCtrl = TextEditingController(text: 'Sita Sharma');
  String unit = AppState.units.first;
  DateTime checkIn = DateTime.now();
  DateTime checkOut = DateTime.now().add(const Duration(days: 3));

  @override
  void dispose() {
    guestCtrl.dispose();
    hostCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate(bool isCheckIn) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isCheckIn ? checkIn : checkOut,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 180)),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.dark(
              primary: AppColors.marigold,
              surface: AppColors.ink2,
              onSurface: AppColors.paper),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        if (isCheckIn) {
          checkIn = picked;
        } else {
          checkOut = picked;
        }
      });
    }
  }

  String _fmt(DateTime d) => '${d.day} ${_month(d.month)}';
  String _month(int m) => const [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec'
      ][m - 1];

  void _submit() {
    if (guestCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter a guest name first')));
      return;
    }
    appState.addBooking(
      guestName: guestCtrl.text.trim(),
      unit: unit,
      hostName: hostCtrl.text.trim().isEmpty ? 'Host' : hostCtrl.text.trim(),
      checkIn: checkIn,
      checkOut: checkOut,
    );
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verification request sent to guest')));
    guestCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('The Guest Gate',
              style: TextStyle(
                  fontFamily: 'Georgia', fontWeight: FontWeight.w600))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
          children: [
            RoleSwitch(
                options: const ['Host', 'Guard'],
                selected: role,
                onChanged: (i) => setState(() => role = i)),
            const SizedBox(height: 18),
            if (role == 0) _hostView() else _guardView(),
          ],
        ),
      ),
    );
  }

  Widget _hostView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Book a short-stay guest',
            style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: AppColors.paper)),
        const SizedBox(height: 4),
        const Text('Same info you\'d already have from any booking platform.',
            style: TextStyle(color: AppColors.muted, fontSize: 13)),
        const SizedBox(height: 16),
        DwarField(
            label: 'Guest name',
            controller: guestCtrl,
            hint: 'e.g. Emily Carter'),
        DwarField(label: 'Host name', controller: hostCtrl),
        DwarDropdown(
            label: 'Unit',
            value: unit,
            options: AppState.units,
            onChanged: (v) => setState(() => unit = v!)),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => _pickDate(true),
                child: _dateBox('Check-in', _fmt(checkIn)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: () => _pickDate(false),
                child: _dateBox('Check-out', _fmt(checkOut)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        PrimaryButton(label: 'Request ID verification', onPressed: _submit),
        const SizedBox(height: 28),
        const Text('Your bookings',
            style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppColors.paper)),
        const SizedBox(height: 10),
        ListenableBuilder(
          listenable: appState,
          builder: (context, _) {
            if (appState.bookings.isEmpty) {
              return const Text('No bookings yet.',
                  style: TextStyle(color: AppColors.mutedDim, fontSize: 13));
            }
            return Column(
              children: appState.bookings.map((b) {
                return MockCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text('${b.guestName} → ${b.unit}',
                                style: const TextStyle(
                                    color: AppColors.paper,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14)),
                          ),
                          StatusBadge(
                            label: b.checkedIn
                                ? 'CHECKED IN'
                                : (b.idVerified ? 'VERIFIED' : 'AWAITING ID'),
                            color: b.checkedIn
                                ? AppColors.sage
                                : (b.idVerified
                                    ? AppColors.marigold
                                    : AppColors.mutedDim),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('${_fmt(b.checkIn)} – ${_fmt(b.checkOut)}',
                          style: const TextStyle(
                              color: AppColors.muted, fontSize: 12)),
                      if (!b.idVerified) ...[
                        const SizedBox(height: 10),
                        OutlinedButton(
                          onPressed: () => appState.verifyGuest(b.id),
                          style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.line)),
                          child: const Text('Simulate guest verifying ID',
                              style: TextStyle(
                                  color: AppColors.paper, fontSize: 12.5)),
                        ),
                      ] else if (b.idVerified && !b.checkedIn) ...[
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: AppColors.ink3,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: AppColors.line)),
                              child: const Icon(Icons.qr_code_2,
                                  color: AppColors.mutedDim, size: 22),
                            ),
                            const SizedBox(width: 10),
                            const Text('QR check-in code ready for guest',
                                style: TextStyle(
                                    color: AppColors.muted, fontSize: 12)),
                          ],
                        ),
                      ],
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

  Widget _dateBox(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
          color: AppColors.ink2,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.line)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(),
              style: const TextStyle(
                  fontFamily: 'Courier',
                  color: AppColors.mutedDim,
                  fontSize: 10)),
          const SizedBox(height: 3),
          Text(value,
              style: const TextStyle(color: AppColors.paper, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _guardView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Guest arrivals',
            style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: AppColors.paper)),
        const SizedBox(height: 4),
        const Text('Verified guests waiting to be scanned in at the gate.',
            style: TextStyle(color: AppColors.muted, fontSize: 13)),
        const SizedBox(height: 14),
        ListenableBuilder(
          listenable: appState,
          builder: (context, _) {
            final waiting = appState.bookings
                .where((b) => b.idVerified && !b.checkedIn)
                .toList();
            final checkedIn =
                appState.bookings.where((b) => b.checkedIn).toList();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (waiting.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    child: Text('No verified guests waiting right now.',
                        style:
                            TextStyle(color: AppColors.mutedDim, fontSize: 13)),
                  ),
                ...waiting.map((b) => MockCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.badge_outlined,
                                  color: AppColors.mutedDim, size: 22),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('${b.guestName} — ID verified',
                              style: const TextStyle(
                                  color: AppColors.paper,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14)),
                          Text('Staying at ${b.unit}, hosted by ${b.hostName}',
                              style: const TextStyle(
                                  color: AppColors.muted, fontSize: 12)),
                          Text('Valid ${_fmt(b.checkIn)} – ${_fmt(b.checkOut)}',
                              style: const TextStyle(
                                  color: AppColors.muted, fontSize: 12)),
                          const SizedBox(height: 10),
                          PrimaryButton(
                              label: 'Scan & confirm entry',
                              onPressed: () => appState.checkInGuest(b.id)),
                        ],
                      ),
                    )),
                if (checkedIn.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text('Currently in the building',
                      style: TextStyle(
                          fontFamily: 'Courier',
                          color: AppColors.mutedDim,
                          fontSize: 11)),
                  const SizedBox(height: 8),
                  ...checkedIn.map((b) => MockCard(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        child: Row(
                          children: [
                            Expanded(
                                child: Text('${b.guestName} → ${b.unit}',
                                    style: const TextStyle(
                                        color: AppColors.paper,
                                        fontSize: 13.5))),
                            const StatusBadge(
                                label: 'CHECKED IN', color: AppColors.sage),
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
