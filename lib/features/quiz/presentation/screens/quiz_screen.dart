import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      appBar: AppBar(
        title: const Text("Daily Quiz", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: 0.4,
              backgroundColor: LingoFlowColors.lightGray,
              valueColor: const AlwaysStoppedAnimation<Color>(LingoFlowColors.primaryBlue),
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            ),
            const SizedBox(height: 48),
            const Text(
              "Question 4 of 10",
              style: TextStyle(color: LingoFlowColors.textSecondary, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            const Text(
              "What is the meaning of 'こんにちは'?",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ).animate().fadeIn().slideY(),
            const SizedBox(height: 48),
            _buildOption("Good Morning"),
            const SizedBox(height: 16),
            _buildOption("Hello / Good Afternoon", isSelected: true),
            const SizedBox(height: 16),
            _buildOption("Good Night"),
            const SizedBox(height: 16),
            _buildOption("Goodbye"),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text("Check Answer"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(String text, {bool isSelected = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isSelected ? LingoFlowColors.softBlue : LingoFlowColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? LingoFlowColors.primaryBlue : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? LingoFlowColors.primaryBlue : LingoFlowColors.textMain,
            ),
          ),
          if (isSelected) const Icon(Icons.check_circle, color: LingoFlowColors.primaryBlue),
        ],
      ),
    ).animate().fadeIn().slideX(begin: 0.1);
  }
}
