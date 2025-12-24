// lib/shapes_screen.dart

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'shapes_data.dart';
import 'shape_screen.dart';  // هننشئ الملف ده في الخطوة الجاية

class ShapesScreen extends StatelessWidget {
  const ShapesScreen({super.key});

  // دالة لتشغيل صوت الشكل عند الضغط في الـ Grid
  Future<void> _playShapeSound(String shapeSound) async {
    final player = AudioPlayer();
    try {
      await player.setAsset(shapeSound);
      await player.play();
    } catch (e) {
      print('Error playing shape sound in grid: $e');
      await player.dispose();
    }
  }

  // دالة لرسم الشكل نفسه داخل الكارت (بدل صورة بسيطة)
  Widget _buildShapeWidget(String shapeName) {
    switch (shapeName.toLowerCase()) {
      case 'circle':
        return Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.red,
          ),
        );
      case 'square':
        return Container(
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(0),
          ),
        );
      case 'triangle':
        return ClipPath(
          clipper: TriangleClipper(),
          child: Container(color: Colors.green),
        );
      case 'rectangle':
        return Container(
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(20),
          ),
        );
      case 'star':
        return const Icon(Icons.star, size: 80, color: Colors.yellow);
      case 'heart':
        return const Icon(Icons.favorite, size: 80, color: Colors.pink);
      case 'oval':
        return Container(
          decoration: BoxDecoration(
            color: Colors.purple,
            borderRadius: BorderRadius.circular(100),
          ),
        );
      case 'diamond':
        return Transform.rotate(
          angle: 0.785,  // 45 درجة
          child: Container(
            color: Colors.teal,
          ),
        );
      default:
        return Container(color: Colors.grey);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Learn Shapes',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.cyanAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.0,
          ),
          itemCount: shapesData.length,
          itemBuilder: (context, index) {
            final item = shapesData[index];

            return GestureDetector(
              onTap: () async {
                await _playShapeSound(item.shapeSound);

                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ShapeScreen(item: item),
                    ),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 120,
                      width: 120,
                      child: _buildShapeWidget(item.shapeName),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item.shapeName,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// كلاس مساعد لرسم المثلث
class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}