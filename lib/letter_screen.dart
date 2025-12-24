// lib/letter_screen.dart

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:perfect_freehand/perfect_freehand.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';

import 'alphabet_data.dart';

class LetterScreen extends StatefulWidget {
  final AlphabetItem item;

  const LetterScreen({super.key, required this.item});

  @override
  State<LetterScreen> createState() => _LetterScreenState();
}

class _LetterScreenState extends State<LetterScreen> {
  late final AudioPlayer player;
  List<PointVector> points = [];
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();  // صح هنا بس
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    player.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void playLetter() async {
    try {
      await player.stop();
      await player.setAsset(widget.item.letterSound);
      await player.play();
    } catch (e) {
      print('Error playing letter sound: $e');
    }
  }

  void playWord() async {
    try {
      await player.stop();
      await player.setAsset(widget.item.wordSound);
      await player.play();
    } catch (e) {
      print('Error playing word sound: $e');
    }
  }

  void clearTracing() {
    setState(() {
      points = [];
    });
  }

  void checkIfGoodDrawing() {
    if (points.length > 100) {
      _confettiController.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item.letter)),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.item.letter,
                      style: const TextStyle(fontSize: 100, fontWeight: FontWeight.bold),
                    ),
                    Image.asset(widget.item.image, height: 150),
                    Text(
                      widget.item.word,
                      style: const TextStyle(fontSize: 40),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(onPressed: playLetter, child: const Text('🔊 Sound Letter')),
                        const SizedBox(width: 20),
                        ElevatedButton(onPressed: playWord, child: const Text('🔊 Sound Word')),
                      ],
                    ),
                  ],
                ),
              ),

              Expanded(
                flex: 3,
                child: Container(
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 5)),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Text(
                          widget.item.letter,
                          style: TextStyle(
                            fontSize: 300,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.withOpacity(0.2),
                          ),
                        ),
                      ),

                      GestureDetector(
                        onPanUpdate: (details) {
                          setState(() {
                            points.add(PointVector(
                              details.localPosition.dx,
                              details.localPosition.dy,
                            ));
                          });
                        },
                        onPanEnd: (details) {
                          points.add(PointVector(points.last.x, points.last.y));
                          checkIfGoodDrawing();
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: CustomPaint(
                            painter: TracingPainter(points),
                            size: Size.infinite,
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: FloatingActionButton(
                          mini: true,
                          onPressed: clearTracing,
                          backgroundColor: Colors.redAccent,
                          child: const Icon(Icons.refresh, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              emissionFrequency: 0.05,
              numberOfParticles: 50,
              gravity: 0.2,
              colors: const [Colors.yellow, Colors.red, Colors.blue, Colors.green, Colors.purple, Colors.orange],
              createParticlePath: drawStar,
            ),
          ),
        ],
      ),
    );
  }
}

Path drawStar(Size size) {
  double degToRad(double deg) => deg * (pi / 180.0);

  const numberOfPoints = 5;
  final halfWidth = size.width / 2;
  final externalRadius = halfWidth;
  final internalRadius = halfWidth / 2.5;
  final degreesPerStep = degToRad(360 / numberOfPoints);
  final halfDegreesPerStep = degreesPerStep / 2;
  final path = Path();
  final fullAngle = degToRad(360);
  path.moveTo(size.width / 2 + halfWidth * cos(0), size.height / 2 + halfWidth * sin(0));

  for (double step = 0; step < fullAngle; step += degreesPerStep) {
    path.lineTo(
      size.width / 2 + externalRadius * cos(step),
      size.height / 2 + externalRadius * sin(step),
    );
    path.lineTo(
      size.width / 2 + internalRadius * cos(step + halfDegreesPerStep),
      size.height / 2 + internalRadius * sin(step + halfDegreesPerStep),
    );
  }
  path.close();
  return path;
}

class TracingPainter extends CustomPainter {
  final List<PointVector> points;

  TracingPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final stroke = getStroke(
      points,
      options:  StrokeOptions(
        size: 20,
        thinning: 0.6,
        smoothing: 0.6,
        streamline: 0.6,
        // taperStart و taperEnd اتشالوا في الإصدار الجديد، فاحذفهم
      ),
    );

    final path = Path();
    path.moveTo(stroke[0].dx, stroke[0].dy);

    for (final point in stroke) {
      path.lineTo(point.dx, point.dy);
    }

    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Colors.blueAccent, Colors.purpleAccent],
      ).createShader(Rect.fromPoints(stroke.first, stroke.last))
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}