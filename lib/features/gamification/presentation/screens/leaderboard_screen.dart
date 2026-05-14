import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      appBar: AppBar(
        title: const Text("Leaderboard", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildPodium(),
          const SizedBox(height: 24),
          Expanded(child: _buildList()),
        ],
      ),
    );
  }

  Widget _buildPodium() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildPodiumSpot("Mila", "2.1k", 2, 80),
          _buildPodiumSpot("Alex", "2.5k", 1, 100),
          _buildPodiumSpot("Ken", "1.8k", 3, 70),
        ],
      ),
    );
  }

  Widget _buildPodiumSpot(String name, String xp, int rank, double height) {
    return Column(
      children: [
        CircleAvatar(
          radius: rank == 1 ? 40 : 30,
          backgroundColor: LingoFlowColors.softPurple,
          child: Text(name[0], style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 8),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text("$xp XP", style: const TextStyle(color: LingoFlowColors.textSecondary, fontSize: 12)),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: height,
          decoration: BoxDecoration(
            gradient: rank == 1 ? LingoFlowColors.primaryGradient : null,
            color: rank != 1 ? LingoFlowColors.softBlue : null,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: Center(
            child: Text(
              "#$rank",
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    ).animate().slideY(begin: 0.2, duration: 600.ms);
  }

  Widget _buildList() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: 10,
        itemBuilder: (context, index) {
          final rank = index + 4;
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                SizedBox(width: 30, child: Text("$rank", style: const TextStyle(color: LingoFlowColors.textSecondary))),
                const CircleAvatar(radius: 20, backgroundColor: LingoFlowColors.lightGray),
                const SizedBox(width: 16),
                const Expanded(child: Text("User Name", style: TextStyle(fontWeight: FontWeight.bold))),
                const Text("1.2k XP", style: TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          );
        },
      ),
    );
  }
}
