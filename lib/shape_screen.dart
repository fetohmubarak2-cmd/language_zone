// lib/shape_screen.dart

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'shapes_data.dart';

class ShapeScreen extends StatefulWidget {
  final ShapeItem item;

  const ShapeScreen({super.key, required this.item});

  @override
  State<ShapeScreen> createState() => _ShapeScreenState();
}

class _ShapeScreenState extends State<ShapeScreen> {
  late final AudioPlayer player;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  void playShapeSound() async {
    try {
      await player.stop();
      await player.setAsset(widget.item.shapeSound);
      await player.play();
    } catch (e) {
      print('Error playing shape sound: $e');
    }
  }

  // دالة لرسم الشكل كبير في الوسط
  Widget _buildLargeShape(String shapeName) {
    switch (shapeName.toLowerCase()) {
      case 'circle':
        return Container(
          width: 300,
          height: 300,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.red,
            boxShadow: [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
        );

      case 'square':
        return Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
        );

      case 'triangle':
        return ClipPath(
          clipper: TriangleClipper(),
          child: Container(
            width: 300,
            height: 300,
            decoration: const BoxDecoration(
              color: Colors.green,
              boxShadow: [
                BoxShadow(
                  color: Colors.black45,
                  blurRadius: 20,
                  offset: Offset(0, 10),
                ),
              ],
            ),
          ),
        );

      case 'rectangle':
        return Container(
          width: 320,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
        );

      case 'star':
        return Container(
          width: 320,
          height: 320,
          alignment: Alignment.center,
          child: const Icon(
            Icons.star,
            size: 300,
            color: Colors.yellow,
          ),
        );

      case 'heart':
        return Container(
          width: 320,
          height: 320,
          alignment: Alignment.center,
          child: const Icon(
            Icons.favorite,
            size: 300,
            color: Colors.pink,
          ),
        );

      case 'oval':
        return Container(
          width: 320,
          height: 220,
          decoration: BoxDecoration(
            color: Colors.purple,
            borderRadius: BorderRadius.circular(160),
            boxShadow: const [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
        );

      case 'diamond':
        return Transform.rotate(
          angle: 0.785, // 45 درجة
          child: Container(
            width: 280,
            height: 280,
            decoration: const BoxDecoration(
              color: Colors.teal,
              boxShadow: [
                BoxShadow(
                  color: Colors.black45,
                  blurRadius: 20,
                  offset: Offset(0, 10),
                ),
              ],
            ),
          ),
        );

      default:
        return Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            color: Colors.grey,
            boxShadow: const [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.item.shapeName,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.cyanAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // اسم الشكل كبير
            Text(
              widget.item.shapeName.toUpperCase(),
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 15,
                    color: Colors.black54,
                    offset: Offset(5, 5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // الشكل الكبير
            _buildLargeShape(widget.item.shapeName),

            const SizedBox(height: 50),

            // زر تشغيل الصوت
            ElevatedButton.icon(
              onPressed: playShapeSound,
              icon: const Icon(Icons.volume_up, size: 40),
              label: const Text(
                'Play Sound',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 25),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                elevation: 20,
              ),
            ),

            const SizedBox(height: 60),
          ],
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