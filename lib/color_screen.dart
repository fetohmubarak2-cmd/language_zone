// lib/color_screen.dart

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'colors_data.dart';

class ColorScreen extends StatefulWidget {
  final ColorItem item;

  const ColorScreen({super.key, required this.item});

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen> {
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

  void playColorSound() async {
    try {
      await player.stop();
      await player.setAsset(widget.item.colorSound);
      await player.play();
    } catch (e) {
      print('Error playing color sound: $e');
    }
  }

  // دالة لتحويل اسم اللون إلى Color حقيقي
  Color _getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'yellow':
        return Colors.yellow;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      case 'pink':
        return Colors.pink;
      case 'brown':
        return Colors.brown;
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.item.colorName,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: _getColorFromName(widget.item.colorName),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              _getColorFromName(widget.item.colorName),
              _getColorFromName(widget.item.colorName).withOpacity(0.6),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // اسم اللون كبير جدًا
            Text(
              widget.item.colorName.toUpperCase(),
              style: TextStyle(
                fontSize: 100,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.5),
                    offset: const Offset(5, 5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // الصورة التمثيلية
            ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Image.asset(
                widget.item.image,
                height: 300,
                width: 300,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 40),

            // الاسم التمثيلي (مثل "Red Apple")
            Text(
              widget.item.displayName,
              style: const TextStyle(
                fontSize: 44,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 60),

            // زر تشغيل الصوت
            ElevatedButton.icon(
              onPressed: playColorSound,
              icon: const Icon(Icons.volume_up, size: 40),
              label: const Text(
                'Play Sound',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: _getColorFromName(widget.item.colorName),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 25),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                elevation: 15,
              ),
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}