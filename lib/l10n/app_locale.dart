import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../models/app_preferences.dart';
import 'app_localizations.dart';

/// App language configuration (used by MaterialApp).
///
/// Rules:
/// * Persian by default; English, Japanese or follow system are available
///   ([localeFor]). Unsupported system languages fall back to Persian.
/// * Global*Localizations make system widgets (date picker, text selection
///   menu, Tooltip, back button, etc.) switch along with it.
/// * The language actually in effect is written back by [resolved] and
///   determines the Accept-Language sent to Spotify.
class AppLocale {
  AppLocale._();

  /// The fixed language for the preference; returns null when following the
  /// system, leaving MaterialApp to resolve it from the system language.
  static Locale? localeFor(AppLanguage language) => switch (language) {
    AppLanguage.system => null,
    AppLanguage.fa => const Locale('fa'),
    AppLanguage.en => const Locale('en'),
    AppLanguage.ja => const Locale('ja'),
  };

  static String _spotifyLanguage = 'fa';

  /// Accept-Language for Spotify requests: fa Persian, en English, ja Japanese.
  /// The server uses it to localize home greetings, section titles, filter
  /// chips and other copy.
  static String get spotifyLanguage => _spotifyLanguage;

  /// Called once the UI language is settled (inside MaterialApp.builder);
  /// returns whether it changed.
  static bool resolved(Locale locale) {
    final next = switch (locale.languageCode) {
      'fa' => 'fa',
      'ja' => 'ja',
      _ => 'en',
    };
    if (next == _spotifyLanguage) return false;
    _spotifyLanguage = next;
    return true;
  }

  /// All supported languages (matching the generated AppLocalizations); fa
  /// comes first, so Persian is the fallback when no system language matches.
  static const List<Locale> supportedLocales = [
    Locale('fa'),
    Locale('en'),
    Locale('ja'),
  ];

  /// App strings + Material / Cupertino / Widgets system strings.
  static const List<LocalizationsDelegate<dynamic>> delegates = [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];
}
