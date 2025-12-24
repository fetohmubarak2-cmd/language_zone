// lib/providers/locale_provider.dart

import 'package:flutter/material.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('ar'); // افتراضي عربي (غيره لـ 'en' لو عايز إنجليزي)

  Locale get locale => _locale;

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }

  void toggleLocale() {
    if (_locale.languageCode == 'ar') {
      setLocale(const Locale('en'));
    } else {
      setLocale(const Locale('ar'));
    }
  }
}

// قائمة اللغات المدعومة
class L10n {
  static final all = [
    const Locale('en'),
    const Locale('ar'),
  ];
}