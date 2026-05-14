import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  _buildStatGrid(),
                  _buildAchievements(),
                  const SizedBox(height: 32),
                  _buildStreakCalendar(),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 80, 24, 40),
      decoration: const BoxDecoration(
        gradient: LingoFlowColors.primaryGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white24,
            child: Icon(FontAwesomeIcons.user, size: 40, color: Colors.white),
          ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
          const SizedBox(height: 16),
          const Text(
            "Alex Johnson",
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ).animate().fadeIn(delay: 200.ms),
          Text(
            "Language Enthusiast",
            style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 16),
          ).animate().fadeIn(delay: 300.ms),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLevelBadge(),
              const SizedBox(width: 12),
              IconButton(
                icon: const Icon(Icons.admin_panel_settings_outlined, color: Colors.white),
                onPressed: () => context.push('/admin'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLevelBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(FontAwesomeIcons.award, color: Colors.amber, size: 18),
          SizedBox(width: 8),
          Text("Level 5 Scholar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildStatGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard("450", "Words Learned", FontAwesomeIcons.book, LingoFlowColors.primaryBlue),
        _buildStatCard("92%", "Accuracy", FontAwesomeIcons.bullseye, LingoFlowColors.primaryPurple),
        _buildStatCard("12h", "Study Time", FontAwesomeIcons.clock, Colors.orange),
        _buildStatCard("15", "Tests Passed", FontAwesomeIcons.checkDouble, LingoFlowColors.success),
      ],
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: LingoFlowColors.cardBackground,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 12, color: LingoFlowColors.textSecondary)),
        ],
      ),
    ).animate().fadeIn().scale();
  }

  Widget _buildAchievements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Achievements", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildBadge("7 Day Streak", FontAwesomeIcons.fire, Colors.orange),
              _buildBadge("Vocabulary Master", FontAwesomeIcons.brain, LingoFlowColors.primaryBlue),
              _buildBadge("Perfect Score", FontAwesomeIcons.star, Colors.amber),
              _buildBadge("Polyglot", FontAwesomeIcons.language, LingoFlowColors.primaryPurple),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(String name, IconData icon, Color color) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    ).animate().fadeIn().slideX();
  }

  Widget _buildStreakCalendar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: LingoFlowColors.cardBackground,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Streak Calendar", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Icon(Icons.calendar_month, color: LingoFlowColors.primaryBlue),
            ],
          ),
          const SizedBox(height: 24),
          // Simplified calendar dots
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) => 
              Column(
                children: [
                  Text(["M", "T", "W", "T", "F", "S", "S"][index], style: const TextStyle(fontSize: 12, color: LingoFlowColors.textSecondary)),
                  const SizedBox(height: 8),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: index < 5 ? LingoFlowColors.primaryBlue : LingoFlowColors.lightGray,
                      shape: BoxShape.circle,
                    ),
                    child: index < 5 ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
                  ),
                ],
              )
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms);
  }
}
