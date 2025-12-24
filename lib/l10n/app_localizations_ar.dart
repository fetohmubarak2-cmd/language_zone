// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'منطقة اللغة';

  @override
  String get welcomeMessage => 'مرحبًا بك في\nمنطقة اللغة';

  @override
  String get learnAlphabet => 'تعلم الحروف';

  @override
  String get learnNumbers => 'تعلم الأرقام 1-10';

  @override
  String get learnColors => 'تعلم الألوان';

  @override
  String get learnShapes => 'تعلم الأشكال';

  @override
  String get playSound => 'شغّل الصوت';
}
