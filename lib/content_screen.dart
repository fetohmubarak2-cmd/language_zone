import 'package:flutter/material.dart';
import 'alphabet_screen.dart';

class ContentScreen extends StatelessWidget {
  const ContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('English Basics'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _item(
              context,
              title: 'Alphabet',
              icon: Icons.text_fields,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AlphabetScreen(),
                  ),
                );
              },
            ),
            _item(
              context,
              title: 'Words',
              icon: Icons.book,
              onTap: () {
                _comingSoon(context);
              },
            ),
            _item(
              context,
              title: 'Pronunciation',
              icon: Icons.record_voice_over,
              onTap: () {
                _comingSoon(context);
              },
            ),
            _item(
              context,
              title: 'Russian',
              icon: Icons.language,
              onTap: () {
                _comingSoon(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context,
      {required String title,
        required IconData icon,
        required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade600,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Coming Soon 🔜')),
    );
  }
}
