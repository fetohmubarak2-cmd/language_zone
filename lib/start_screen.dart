// lib/start_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';
import 'providers/locale_provider.dart';

import 'alphabet_screen.dart';
import 'numbers_screen.dart';
import 'colors_screen.dart';
import 'shapes_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final localeProvider = Provider.of<LocaleProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // زر تبديل اللغة في الـ AppBar (هيبان دايمًا وواضح)
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  localeProvider.locale.languageCode == 'ar' ? 'EN' : 'عربي',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              onPressed: localeProvider.toggleLocale,
            ),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,  // عشان الـ gradient يغطي تحت الـ AppBar
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueAccent, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 60),  // مسافة بعد الـ AppBar

                Center(child: Image.asset('assets/images/logo.png', width: 160)),
                const SizedBox(height: 30),

                Center(
                  child: Text(
                    loc.welcomeMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 10,
                          color: Colors.black45,
                          offset: Offset(3, 3),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 60),

                // الأزرار في الوسط
                Center(
                  child: Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.blueAccent,
                          padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 22),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                          elevation: 12,
                        ),
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AlphabetScreen())),
                        child: Text(loc.learnAlphabet, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 25),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.orangeAccent,
                          padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 22),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                          elevation: 12,
                        ),
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NumbersScreen())),
                        child: Text(loc.learnNumbers, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 25),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.deepPurpleAccent,
                          padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 22),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                          elevation: 12,
                        ),
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ColorsScreen())),
                        child: Text(loc.learnColors, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 25),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 22),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                          elevation: 12,
                        ),
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ShapesScreen())),
                        child: Text(loc.learnShapes, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }
}