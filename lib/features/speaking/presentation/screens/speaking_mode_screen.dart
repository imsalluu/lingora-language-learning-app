import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class SpeakingModeScreen extends StatefulWidget {
  const SpeakingModeScreen({super.key});

  @override
  State<SpeakingModeScreen> createState() => _SpeakingModeScreenState();
}

class _SpeakingModeScreenState extends State<SpeakingModeScreen> {
  bool _isListening = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      appBar: AppBar(
        title: const Text("Speaking Practice"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          _buildAIAssistant(),
          const SizedBox(height: 40),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Column(
                children: [
                  const Text("Repeat this sentence:", style: TextStyle(color: LingoFlowColors.textSecondary)),
                  const SizedBox(height: 16),
                  const Text(
                    "こんにちは、お元気ですか？",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "Konnichiwa, o-genki desu ka?",
                    style: TextStyle(fontSize: 16, color: LingoFlowColors.primaryBlue),
                  ),
                  const Spacer(),
                  _buildVoiceControls(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIAssistant() {
    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LingoFlowColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: LingoFlowColors.primaryBlue.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: const Icon(FontAwesomeIcons.robot, color: Colors.white, size: 50),
        )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .scale(duration: 2.seconds, begin: const Offset(1.0, 1.0), end: const Offset(1.1, 1.1)),
        const SizedBox(height: 24),
        const Text(
          "I'm listening...",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ).animate(target: _isListening ? 1 : 0).fadeIn(),
      ],
    );
  }

  Widget _buildVoiceControls() {
    return Column(
      children: [
        if (_isListening)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) => 
              Container(
                width: 4,
                height: 20,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: LingoFlowColors.primaryBlue,
                  borderRadius: BorderRadius.circular(2),
                ),
              ).animate(onPlay: (controller) => controller.repeat(reverse: true))
               .scaleY(duration: (400 + (index * 100)).ms, begin: 0.5, end: 2.5)
            ),
          ),
        const SizedBox(height: 32),
        GestureDetector(
          onTapDown: (_) => setState(() => _isListening = true),
          onTapUp: (_) => setState(() => _isListening = false),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _isListening ? LingoFlowColors.error : LingoFlowColors.primaryBlue,
              boxShadow: [
                BoxShadow(
                  color: (_isListening ? LingoFlowColors.error : LingoFlowColors.primaryBlue).withOpacity(0.3),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Icon(
              _isListening ? FontAwesomeIcons.stop : FontAwesomeIcons.microphone,
              color: Colors.white,
              size: 32,
            ),
          ).animate(target: _isListening ? 1 : 0).scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2)),
        ),
        const SizedBox(height: 16),
        Text(
          _isListening ? "Release to stop" : "Hold to speak",
          style: const TextStyle(color: LingoFlowColors.textSecondary),
        ),
      ],
    );
  }
}
