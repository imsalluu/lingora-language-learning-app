import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  bool _isFlipped = false;
  int _currentIndex = 0;

  final List<Map<String, String>> _cards = [
    {'front': 'こんにちは', 'back': 'Hello / Good Afternoon'},
    {'front': 'ありがとう', 'back': 'Thank you'},
    {'front': 'さようなら', 'back': 'Goodbye'},
  ];

  void _nextCard() {
    setState(() {
      _isFlipped = false;
      _currentIndex = (_currentIndex + 1) % _cards.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      appBar: AppBar(
        title: const Text("SRS Flashcards", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => setState(() => _isFlipped = !_isFlipped),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: 300,
                height: 400,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20),
                  ],
                  border: Border.all(color: LingoFlowColors.softBlue, width: 2),
                ),
                child: Center(
                  child: Text(
                    _isFlipped ? _cards[_currentIndex]['back']! : _cards[_currentIndex]['front']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: _isFlipped ? 24 : 40,
                      fontWeight: FontWeight.bold,
                      color: _isFlipped ? LingoFlowColors.primaryPurple : LingoFlowColors.textMain,
                    ),
                  ),
                ),
              ).animate(target: _isFlipped ? 1 : 0).custom(
                    builder: (context, value, child) => Transform(
                      transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateY(value * 3.1415),
                      alignment: Alignment.center,
                      child: value > 0.5 ? Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()..rotateY(3.1415),
                        child: child,
                      ) : child,
                    ),
                  ),
            ),
            const SizedBox(height: 60),
            if (_isFlipped)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _RatingButton(label: "Again", color: Colors.red, onTap: _nextCard),
                  const SizedBox(width: 12),
                  _RatingButton(label: "Hard", color: Colors.orange, onTap: _nextCard),
                  const SizedBox(width: 12),
                  _RatingButton(label: "Good", color: Colors.blue, onTap: _nextCard),
                  const SizedBox(width: 12),
                  _RatingButton(label: "Easy", color: Colors.green, onTap: _nextCard),
                ],
              ).animate().fadeIn().slideY(begin: 0.2)
            else
              const Text("Tap to reveal answer", style: TextStyle(color: LingoFlowColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _RatingButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _RatingButton({required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withOpacity(0.1),
        foregroundColor: color,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
