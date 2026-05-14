import 'package:flutter/material.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class WritingCheckerScreen extends StatefulWidget {
  const WritingCheckerScreen({super.key});

  @override
  State<WritingCheckerScreen> createState() => _WritingCheckerScreenState();
}

class _WritingCheckerScreenState extends State<WritingCheckerScreen> {
  final TextEditingController _controller = TextEditingController();
  String _feedback = "";

  void _checkWriting() {
    setState(() {
      _feedback = "AI is analyzing your sentence...\n\nResult: 'Watashi wa sushi suki desu' is understandable, but 'Watashi wa sushi ga suki desu' is more natural.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      appBar: AppBar(
        title: const Text("AI Writing Checker", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Write something in Japanese or English:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Enter your sentence here...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _checkWriting,
                child: const Text("Check Grammar"),
              ),
            ),
            const SizedBox(height: 32),
            if (_feedback.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: LingoFlowColors.softBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(_feedback, style: const TextStyle(fontWeight: FontWeight.w500)),
              ),
          ],
        ),
      ),
    );
  }
}
