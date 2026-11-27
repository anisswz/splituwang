import 'package:flutter/material.dart';
import '../models/split_mode.dart';
import '../theme/app_colors.dart';
import '../widgets/mode_option_card.dart';
import 'home_screen.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  void _open(BuildContext context, SplitMode mode) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => HomeScreen(initialMode: mode)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.receipt_long_outlined,
                        size: 32, color: AppColors.green),
                  ),
                  const SizedBox(height: 24),
                  const Text('Tip Splitter',
                      style: TextStyle(
                          fontSize: 30, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  const Text('How do you want to split the bill?',
                      style: TextStyle(fontSize: 15, color: Colors.black54)),
                  const SizedBox(height: 32),
                  ModeOptionCard(
                    icon: Icons.receipt_long_outlined,
                    title: 'By amount',
                    subtitle: 'Everyone pays for what they had.',
                    onTap: () => _open(context, SplitMode.byAmount),
                  ),
                  const SizedBox(height: 14),
                  ModeOptionCard(
                    icon: Icons.groups_outlined,
                    title: 'Split equally',
                    subtitle: 'Share the total evenly between everyone.',
                    onTap: () => _open(context, SplitMode.equally),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}