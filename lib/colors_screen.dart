// lib/colors_screen.dart

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'colors_data.dart';
import 'color_screen.dart';  // هننشئ الملف ده في الخطوة الجاية

class ColorsScreen extends StatelessWidget {
  const ColorsScreen({super.key});

  // دالة لتشغيل صوت اللون عند الضغط في الـ Grid
  Future<void> _playColorSound(String colorSound) async {
    final player = AudioPlayer();
    try {
      await player.setAsset(colorSound);
      await player.play();
    } catch (e) {
      print('Error playing color sound in grid: $e');
      await player.dispose();
    }
  }

  // دالة لتحويل اسم اللون إلى Color حقيقي عشان الخلفية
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
        title: const Text(
          'Learn Colors',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.pinkAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,           // 2 أعمدة عشان الألوان تبقى كبيرة وواضحة
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.0,
          ),
          itemCount: colorsData.length,
          itemBuilder: (context, index) {
            final item = colorsData[index];

            return GestureDetector(
              onTap: () async {
                // شغل صوت اللون أولاً
                await _playColorSound(item.colorSound);

                // بعد كده انتقل لشاشة التفاصيل
                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ColorScreen(item: item),
                    ),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: _getColorFromName(item.colorName),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 8),
                    ),
                  ],
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: Center(
                  child: Text(
                    item.colorName,
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: item.colorName.toLowerCase() == 'black' ||
                          item.colorName.toLowerCase() == 'brown' ||
                          item.colorName.toLowerCase() == 'purple'
                          ? Colors.white
                          : Colors.black,  // نص أبيض على الألوان الغامقة
                      shadows: const [
                        Shadow(
                          blurRadius: 4,
                          color: Colors.black45,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}