// lib/number_screen.dart

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'numbers_data.dart';

class NumberScreen extends StatefulWidget {
  final NumberItem item;

  const NumberScreen({super.key, required this.item});

  @override
  State<NumberScreen> createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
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

  void playNumber() async {
    try {
      await player.stop();
      await player.setAsset(widget.item.numberSound);
      await player.play();
    } catch (e) {
      print('Error playing number sound: $e');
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Number ${widget.item.number}',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orangeAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orangeAccent, Colors.yellowAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // الرقم كبير جدًا
            Text(
              widget.item.number,
              style: const TextStyle(
                fontSize: 120,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 10.0,
                    color: Colors.black45,
                    offset: Offset(5.0, 5.0),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // الصورة التمثيلية
            Image.asset(
              widget.item.image,
              height: 250,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 30),

            // الكلمة (مثل "One Apple")
            Text(
              widget.item.word,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 50),

            // أزرار الصوت
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: playNumber,
                  icon: const Icon(Icons.volume_up, size: 30),
                  label: const Text(
                    'Sound Number',
                    style: TextStyle(fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.orangeAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                const SizedBox(width: 30),
                ElevatedButton.icon(
                  onPressed: playWord,
                  icon: const Icon(Icons.volume_up, size: 30),
                  label: const Text(
                    'Sound Word',
                    style: TextStyle(fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.orangeAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}