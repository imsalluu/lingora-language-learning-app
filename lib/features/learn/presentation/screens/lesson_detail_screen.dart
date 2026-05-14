import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class LessonDetailScreen extends StatefulWidget {
  final String title;
  const LessonDetailScreen({required this.title, super.key});

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  int _currentStep = 0;
  final int _totalSteps = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (_currentStep + 1) / _totalSteps,
            backgroundColor: LingoFlowColors.lightGray,
            valueColor: const AlwaysStoppedAnimation<Color>(LingoFlowColors.primaryBlue),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: _buildStepContent(),
          ),
          _buildNavBar(),
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _VocabularyStep();
      case 1:
        return _GrammarStep();
      case 2:
        return _QuizStep();
      case 3:
        return _SpeakingStep();
      default:
        return const Center(child: Text("Lesson Complete!"));
    }
  }

  Widget _buildNavBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: LingoFlowColors.lightGray)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentStep > 0)
            TextButton(
              onPressed: () => setState(() => _currentStep--),
              child: const Text("Previous"),
            )
          else
            const SizedBox(width: 80),
          FilledButton(
            onPressed: () {
              if (_currentStep < _totalSteps - 1) {
                setState(() => _currentStep++);
              } else {
                Navigator.pop(context);
              }
            },
            child: Text(_currentStep == _totalSteps - 1 ? "Finish" : "Continue"),
          ),
        ],
      ),
    );
  }
}

class _VocabularyStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Vocabulary", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          _WordCard(word: "こんにちは", romaji: "Konnichiwa", translation: "Hello / Good Day"),
          const SizedBox(height: 16),
          _WordCard(word: "ありがとう", romaji: "Arigato", translation: "Thank you"),
          const SizedBox(height: 16),
          _WordCard(word: "さようなら", romaji: "Sayonara", translation: "Goodbye"),
        ],
      ),
    ).animate().fadeIn();
  }
}

class _WordCard extends StatelessWidget {
  final String word;
  final String romaji;
  final String translation;

  const _WordCard({required this.word, required this.romaji, required this.translation});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: LingoFlowColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LingoFlowColors.softBlue),
      ),
      child: Row(
        children: [
          const Icon(FontAwesomeIcons.volumeHigh, color: LingoFlowColors.primaryBlue),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(word, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text(romaji, style: const TextStyle(color: LingoFlowColors.textSecondary)),
              const SizedBox(height: 4),
              Text(translation, style: const TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}

class _GrammarStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Grammar Point", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          Text("Subject Particle WA (は)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          SizedBox(height: 12),
          Text("In Japanese, 'WA' marks the topic of the sentence. It follows the noun you are talking about."),
          SizedBox(height: 24),
          Text("Example:", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text("Watashi wa Tanaka desu.\n(I am Tanaka.)", style: TextStyle(fontStyle: FontStyle.italic)),
        ],
      ),
    ).animate().fadeIn();
  }
}

class _QuizStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Quick Quiz Implementation Here")).animate().fadeIn();
  }
}

class _SpeakingStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("AI Speaking Practice Implementation Here")).animate().fadeIn();
  }
}
