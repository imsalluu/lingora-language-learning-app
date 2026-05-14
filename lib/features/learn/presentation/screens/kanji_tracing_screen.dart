import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class KanjiTracingScreen extends StatefulWidget {
  final String kanji;
  const KanjiTracingScreen({required this.kanji, super.key});

  @override
  State<KanjiTracingScreen> createState() => _KanjiTracingScreenState();
}

class _KanjiTracingScreenState extends State<KanjiTracingScreen> {
  final List<Offset?> _points = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      appBar: AppBar(
        title: const Text("Kanji Tracing", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          Text(
            widget.kanji,
            style: TextStyle(
              fontSize: 120,
              color: LingoFlowColors.textMain.withOpacity(0.1),
              fontWeight: FontWeight.w100,
            ),
          ),
          const SizedBox(height: 20),
          const Text("Trace the stroke order below", style: TextStyle(color: LingoFlowColors.textSecondary)),
          const Spacer(),
          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: LingoFlowColors.softBlue, width: 2),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20),
                ],
              ),
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    RenderBox renderBox = context.findRenderObject() as RenderBox;
                    _points.add(renderBox.globalToLocal(details.globalPosition));
                  });
                },
                onPanEnd: (details) => _points.add(null),
                child: CustomPaint(
                  painter: _TracingPainter(_points),
                  size: Size.infinite,
                ),
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.refresh, size: 32, color: LingoFlowColors.textSecondary),
                  onPressed: () => setState(() => _points.clear()),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Verify Stroke"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TracingPainter extends CustomPainter {
  final List<Offset?> points;
  _TracingPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = LingoFlowColors.primaryBlue
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 8.0;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_TracingPainter oldDelegate) => true;
}
