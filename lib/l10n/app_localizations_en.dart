// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Language Zone';

  @override
  String get welcomeMessage => 'Welcome to\nLanguage Zone';

  @override
  String get learnAlphabet => 'Learn Alphabet';

  @override
  String get learnNumbers => 'Learn Numbers 1-10';

  @override
  String get learnColors => 'Learn Colors';

  @override
  String get learnShapes => 'Learn Shapes';

  @override
  String get playSound => 'Play Sound';
}
