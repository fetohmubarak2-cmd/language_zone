// lib/alphabet_screen.dart

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';  // أضف الإمبورت ده
import 'alphabet_data.dart';
import 'letter_screen.dart';

class AlphabetScreen extends StatelessWidget {
  const AlphabetScreen({super.key});

  // دالة منفصلة لتشغيل الصوت عشان نستخدمها في أكتر من مكان لو عايزين
  Future<void> _playLetterSound(String letterSound) async {
    final player = AudioPlayer();
    try {
      await player.setAsset(letterSound);
      await player.play();
      // مش محتاجين dispose هنا لأن الصوت قصير والـ player هيتدمر لوحده
      // لو عايز تتأكد، ممكن تضيف: await player.dispose(); بعد ما يخلص
    } catch (e) {
      print('Error playing sound in grid: $e');
      await player.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alphabet'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.0,  // عشان الكروت تبقى مربعة
        ),
        itemCount: alphabetData.length,
        itemBuilder: (context, index) {
          final item = alphabetData[index];

          return GestureDetector(
            onTap: () async {
              // أول حاجة: شغل صوت الحرف فورًا
              await _playLetterSound(item.letterSound);

              // بعد كده روح لشاشة التفاصيل
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LetterScreen(item: item),
                  ),
                );
              }
            },
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                item.letter,
                style: const TextStyle(
                  fontSize: 36,  // كبرت الخط شوية عشان يبقى أوضح
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}