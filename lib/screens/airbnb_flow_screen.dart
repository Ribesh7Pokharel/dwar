import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/flow_scaffold.dart';

class AirbnbFlowScreen extends StatelessWidget {
  const AirbnbFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      flowTitle: 'The Guest Gate',
      steps: [
        FlowStep(
          eyebrow: 'STEP 1 OF 5 · BEFORE ARRIVAL',
          title: 'The host books the stay',
          description:
              "Guest details, dates, and unit are entered days before check-in — the building knows in advance, not when a stranger's already at the door.",
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'HOST · 4B SHORT-STAY', right: 'TODAY'),
              MockCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    FieldRow(label: 'Guest name', value: 'Emily Carter'),
                    FieldRow(label: 'Stay dates', value: '10 – 14 Aug 2026'),
                    FieldRow(label: 'Unit', value: '4B — Grande Towers'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.marigold,
                    disabledBackgroundColor: AppColors.marigold,
                    disabledForegroundColor: AppColors.ink,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text('Request ID verification'),
                ),
              ),
            ],
          ),
        ),
        FlowStep(
          eyebrow: "STEP 2 OF 5 · GUEST'S PHONE",
          title: 'The guest verifies before they land',
          description:
              'A link goes to the guest to upload ID — done once, before travel, not fumbled with at a security desk holding luggage.',
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'EMILY CARTER · GUEST', right: '2 DAYS AGO'),
              MockCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('UPLOAD ID', style: Theme.of(context).textTheme.labelSmall),
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.ink3,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.line),
                      ),
                      alignment: Alignment.center,
                      child: const Text('🪪  Passport', style: TextStyle(color: AppColors.mutedDim)),
                    ),
                    const SizedBox(height: 12),
                    const FieldRow(label: 'Phone number', value: '+44 7700 900123'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.marigold,
                    disabledBackgroundColor: AppColors.marigold,
                    disabledForegroundColor: AppColors.ink,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text('Submit verification'),
                ),
              ),
            ],
          ),
        ),
        FlowStep(
          eyebrow: 'STEP 3 OF 5 · CONFIRMED',
          title: 'A code, not a name shouted at a gate',
          description:
              'Once verified, the guest gets a QR check-in code tied to their stay — it expires automatically the day they leave.',
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'EMILY CARTER · GUEST', right: '10 AUG 2026'),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.ink2,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.line),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 140, height: 140,
                      decoration: BoxDecoration(
                        color: AppColors.ink3,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.line),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Icons.qr_code_2, color: AppColors.mutedDim, size: 64),
                    ),
                    const SizedBox(height: 14),
                    const StatusBadge(label: 'VALID 10–14 AUG', color: AppColors.marigold),
                  ],
                ),
              ),
            ],
          ),
        ),
        FlowStep(
          eyebrow: 'STEP 4 OF 5 · AT THE GATE',
          title: 'The guard already knows who this is',
          description:
              "One scan pulls up the verified guest, their host, and their stay window — a decision the guard can actually make, instead of a judgment call on a stranger.",
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'GUARD · GATE 1', right: '10 AUG, 6:40 PM'),
              MockCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(Icons.badge_outlined, color: AppColors.mutedDim, size: 30),
                    SizedBox(height: 10),
                    FieldRow(label: 'Guest', value: 'Emily Carter — ID verified'),
                    FieldRow(label: 'Staying at', value: '4B, hosted by Sita Sharma'),
                    FieldRow(label: 'Valid', value: '10 – 14 Aug 2026'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.marigold,
                    disabledBackgroundColor: AppColors.marigold,
                    disabledForegroundColor: AppColors.ink,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text('Confirm entry'),
                ),
              ),
            ],
          ),
        ),
        FlowStep(
          eyebrow: 'STEP 5 OF 5 · BUILDING-WIDE VISIBILITY',
          title: "Neighbours aren't left guessing",
          description:
              "Residents and the committee can see who's staying where, for how long — the transparency a permanent resident already has by default.",
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'BUILDING ADMIN', right: 'TODAY'),
              MockCard(
                child: Column(
                  children: const [
                    LogRow(who: 'Emily Carter → 4B', time: 'till 14 Aug'),
                    LogRow(who: 'Marco Lin → 7A', time: 'till 12 Aug'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Align(
                alignment: Alignment.centerLeft,
                child: StatusBadge(label: 'BOTH GUESTS ID-VERIFIED', color: AppColors.sage),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
