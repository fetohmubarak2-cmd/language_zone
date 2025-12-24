// lib/numbers_screen.dart

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'numbers_data.dart';
import 'number_screen.dart';

class NumbersScreen extends StatelessWidget {
  const NumbersScreen({super.key});

  Future<void> _playNumberSound(String numberSound) async {
    final player = AudioPlayer();
    try {
      await player.setAsset(numberSound);
      await player.play();
    } catch (e) {
      print('Error playing number sound in grid: $e');
      await player.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Numbers 1-10',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orangeAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orangeAccent, Colors.yellowAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.0,
          ),
          itemCount: numbersData.length,  // ← ده اللي كان ناقص! مهم جدًا
          itemBuilder: (context, index) {  // ← تأكد إن البارامترز صح
            final item = numbersData[index];

            return GestureDetector(
              onTap: () async {
                await _playNumberSound(item.numberSound);

                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => NumberScreen(item: item),
                    ),
                  );
                }
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  border: Border.all(color: Colors.orangeAccent, width: 4),
                ),
                child: Text(
                  item.number,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.orangeAccent,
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