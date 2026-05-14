import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lingoflow/core/constants/lingoflow_colors.dart';

import 'lesson_detail_screen.dart';

class LearnModeScreen extends ConsumerWidget {
  const LearnModeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      appBar: AppBar(
        title: const Text("Learn", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Writing Systems"),
            const SizedBox(height: 16),
            _buildLessonCard(context, "Hiragana Basics", "Master the first writing system", 0.8, FontAwesomeIcons.penNib),
            const SizedBox(height: 12),
            _buildLessonCard(context, "Katakana Mastery", "Learn loan words and names", 0.3, FontAwesomeIcons.pencil),
            const SizedBox(height: 32),
            
            _buildSectionTitle("Vocabulary"),
            const SizedBox(height: 16),
            _buildLessonCard(context, "Greetings", "Common daily expressions", 1.0, FontAwesomeIcons.handPeace),
            const SizedBox(height: 12),
            _buildLessonCard(context, "Food & Drinks", "Ordering at a restaurant", 0.0, FontAwesomeIcons.utensils),
            const SizedBox(height: 32),
            
            _buildSectionTitle("Grammar"),
            const SizedBox(height: 16),
            _buildLessonCard(context, "Sentence Structure", "Particles WA and GA", 0.5, FontAwesomeIcons.layerGroup),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: LingoFlowColors.textMain),
    ).animate().fadeIn().slideX();
  }

  Widget _buildLessonCard(BuildContext context, String title, String subtitle, double progress, IconData icon) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LessonDetailScreen(title: title)),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: LingoFlowColors.cardBackground,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: progress == 1.0 ? LingoFlowColors.success.withOpacity(0.1) : LingoFlowColors.softBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                progress == 1.0 ? Icons.check_circle_rounded : icon,
                color: progress == 1.0 ? LingoFlowColors.success : LingoFlowColors.primaryBlue,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: LingoFlowColors.textSecondary, fontSize: 13)),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: LingoFlowColors.lightGray,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        progress == 1.0 ? LingoFlowColors.success : LingoFlowColors.primaryBlue,
                      ),
                      minHeight: 4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: LingoFlowColors.textSecondary),
          ],
        ),
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }
}
