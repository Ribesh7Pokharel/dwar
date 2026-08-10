import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/flow_scaffold.dart';

class ApartmentFlowScreen extends StatelessWidget {
  const ApartmentFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      flowTitle: 'The Guard Gate',
      steps: [
        FlowStep(
          eyebrow: 'STEP 1 OF 5 · AT THE GATE',
          title: 'A visitor arrives',
          description:
              "The guard opens Dwar instead of the paper register — name, purpose, and unit take fifteen seconds to log.",
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'GUARD · GATE 1', right: '4:12 PM'),
              MockCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.ink3,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.line, style: BorderStyle.solid),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Icons.camera_alt_outlined, color: AppColors.mutedDim, size: 20),
                    ),
                    const SizedBox(height: 12),
                    const FieldRow(label: 'Visitor name', value: 'Suman Rai'),
                    const FieldRow(label: 'Purpose', value: 'Delivery — Daraz'),
                    const FieldRow(label: 'Visiting unit', value: 'Flat 4B — Sharma residence'),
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
                  child: const Text('Send for approval'),
                ),
              ),
            ],
          ),
        ),
        FlowStep(
          eyebrow: 'STEP 2 OF 5 · RESIDENT\'S PHONE',
          title: "The resident gets asked, not told",
          description:
              'A push notification reaches 4B the moment the guard submits the entry — before the visitor even reaches the lobby.',
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'SITA SHARMA · 4B', right: '4:12 PM'),
              MockCard(
                borderColor: AppColors.marigoldDeep,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GATE 1 · GUARD REQUEST', style: TextStyle(color: AppColors.marigold, fontFamily: 'Courier', fontSize: 11)),
                    const SizedBox(height: 8),
                    const Text(
                      'Suman Rai is at the gate for you — Delivery (Daraz). Let them in?',
                      style: TextStyle(color: AppColors.paper, fontSize: 14, height: 1.4),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: null,
                            style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.terracotta)),
                            child: const Text('Deny', style: TextStyle(color: AppColors.terracotta)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.sage,
                              disabledBackgroundColor: AppColors.sage,
                              disabledForegroundColor: AppColors.ink,
                            ),
                            child: const Text('Approve'),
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
        FlowStep(
          eyebrow: 'STEP 3 OF 5 · ONE TAP',
          title: 'Approve, without leaving the couch',
          description:
              "No intercom, no walking down four flights. One tap, and the guard's screen updates in real time.",
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'SITA SHARMA · 4B', right: '4:12 PM'),
              MockCard(
                child: Column(
                  children: const [
                    SizedBox(height: 8),
                    StatusBadge(label: 'APPROVED', color: AppColors.sage),
                    SizedBox(height: 10),
                    Text('You approved Suman Rai for Flat 4B', style: TextStyle(color: AppColors.paper, fontSize: 14)),
                    SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        ),
        FlowStep(
          eyebrow: 'STEP 4 OF 5 · BACK AT THE GATE',
          title: 'The guard sees the answer instantly',
          description:
              "No callback, no guessing. The guard's screen confirms who approved it and when — visible proof, not a verbal \"ok send them up.\"",
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'GUARD · GATE 1', right: '4:13 PM'),
              MockCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    StatusBadge(label: 'ENTRY APPROVED', color: AppColors.sage),
                    SizedBox(height: 12),
                    FieldRow(label: 'Approved by', value: 'Sita Sharma — Flat 4B'),
                    FieldRow(label: 'Time', value: '4:13 PM, 10 Aug 2026'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: null,
                  style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.line), padding: const EdgeInsets.symmetric(vertical: 13)),
                  child: const Text('Log entry & open gate', style: TextStyle(color: AppColors.paper)),
                ),
              ),
            ],
          ),
        ),
        FlowStep(
          eyebrow: 'STEP 5 OF 5 · THE RECORD',
          title: 'Every entry, kept — automatically',
          description:
              "The paper register disappears. What's left is a searchable log the committee can actually use after an incident, instead of a guard's memory.",
          content: Column(
            children: [
              const MockPhoneStatusRow(left: 'GATE 1 · TODAY', right: '4:14 PM'),
              MockCard(
                child: Column(
                  children: const [
                    LogRow(who: 'Suman Rai → 4B', time: '4:13 PM'),
                    LogRow(who: 'Maya Gurung → 2A', time: '3:47 PM'),
                    LogRow(who: 'Ramesh KC → 6C', time: '3:20 PM'),
                    LogRow(who: 'Foodmandu → 1F', time: '2:58 PM'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
