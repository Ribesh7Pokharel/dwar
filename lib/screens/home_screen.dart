import 'package:flutter/material.dart';
import '../theme.dart';
import 'apartment_flow_screen.dart';
import 'airbnb_flow_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 28, 22, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 10, height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.marigold,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    transform: Matrix4.rotationZ(0.785),
                  ),
                  const SizedBox(width: 10),
                  const Text('Dwar', style: TextStyle(fontFamily: 'Georgia', fontWeight: FontWeight.w700, fontSize: 20, color: AppColors.paper)),
                  const SizedBox(width: 8),
                  const Text('— द्वार', style: TextStyle(color: AppColors.muted, fontSize: 14)),
                ],
              ),
              const SizedBox(height: 4),
              const Text("who's at your gate — right now", style: TextStyle(fontFamily: 'Courier', color: AppColors.muted, fontSize: 12)),

              const SizedBox(height: 40),
              const Text(
                "Every building has a gate.",
                style: TextStyle(fontFamily: 'Georgia', fontWeight: FontWeight.w600, fontSize: 30, color: AppColors.paper, height: 1.15),
              ),
              const Text(
                "Most still run on memory and paper.",
                style: TextStyle(fontFamily: 'Georgia', fontWeight: FontWeight.w600, fontStyle: FontStyle.italic, fontSize: 30, color: AppColors.marigold, height: 1.2),
              ),
              const SizedBox(height: 14),
              const Text(
                "Dwar puts a verified record between your door and everyone who wants through it — whether they live there, or they're staying the weekend.",
                style: TextStyle(color: AppColors.muted, fontSize: 15, height: 1.55),
              ),

              const SizedBox(height: 36),
              _GateCard(
                kicker: 'FLOW 01 · RESIDENT BUILDINGS',
                title: 'The Guard Gate',
                desc: 'A visitor arrives, the guard logs it, the resident approves from their phone — before anyone reaches the door.',
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ApartmentFlowScreen())),
              ),
              const SizedBox(height: 16),
              _GateCard(
                kicker: 'FLOW 02 · SHORT-STAY GUESTS',
                title: 'The Guest Gate',
                desc: "A host books a guest, ID gets verified ahead of arrival, and the building knows exactly who's staying in 4B tonight.",
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AirbnbFlowScreen())),
              ),

              const SizedBox(height: 32),
              const Divider(color: AppColors.line),
              const SizedBox(height: 14),
              const Text(
                'Concept demo · mock data only · prepared for partner review',
                style: TextStyle(fontFamily: 'Courier', color: AppColors.mutedDim, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GateCard extends StatelessWidget {
  final String kicker;
  final String title;
  final String desc;
  final VoidCallback onTap;

  const _GateCard({required this.kicker, required this.title, required this.desc, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.ink2, AppColors.ink3],
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(kicker, style: const TextStyle(fontFamily: 'Courier', color: AppColors.muted, fontSize: 10.5, letterSpacing: 0.5)),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontFamily: 'Georgia', fontWeight: FontWeight.w600, fontSize: 22, color: AppColors.paper)),
            const SizedBox(height: 8),
            Text(desc, style: const TextStyle(color: AppColors.muted, fontSize: 13.5, height: 1.5)),
            const SizedBox(height: 14),
            Row(
              children: const [
                Text('Open the demo', style: TextStyle(fontFamily: 'Courier', color: AppColors.marigold, fontSize: 12)),
                SizedBox(width: 6),
                Icon(Icons.arrow_forward, color: AppColors.marigold, size: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
