import 'package:flutify_app/l10n/app_locale.dart';
import 'package:flutify_app/l10n/app_localizations.dart';
import 'package:flutify_app/models/app_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => AppLocale.resolved(const Locale('fa')));

  test(
    'catalog pagination and search errors are localized in every locale',
    () async {
      for (final locale in AppLocale.supportedLocales) {
        final strings = await AppLocalizations.delegate.load(locale);
        expect(strings.commonLoadMore, isNotEmpty);
        expect(strings.searchFailedTitle, isNotEmpty);
        expect(strings.searchFailedMessage, isNotEmpty);
        expect(strings.artistNoAlbums, isNotEmpty);
        expect(strings.artistNoSongs, isNotEmpty);
        expect(
          strings.searchFailedTitle,
          isNot(strings.searchNoResultsTitle('query')),
        );
      }
    },
  );

  test(
    'Japanese resolves from system, persists and localizes Spotify',
    () async {
      final locale = basicLocaleListResolution([
        const Locale('ja', 'JP'),
      ], AppLocale.supportedLocales);
      expect(locale.languageCode, 'ja');
      expect(AppLocale.localeFor(AppLanguage.ja), const Locale('ja'));
      final restored = AppPreferences.decode(
        AppPreferences.defaults.copyWith(language: AppLanguage.ja).encode(),
      );
      expect(restored.language, AppLanguage.ja);
      AppLocale.resolved(locale);
      expect(AppLocale.spotifyLanguage, 'ja');
      final strings = await AppLocalizations.delegate.load(locale);
      expect(strings.homeRefresh, 'ホームを更新');
      expect(strings.settingsLanguageJa, '日本語');
      expect(strings.songCount(12), '12 曲');
      expect(strings.settingsCacheMigrated(1, 2, 3), '1 ファイルを移動、2 件使用中、3 件失敗');
    },
  );
  test(
    'system Persian resolves, sets the Spotify language and falls back to Persian',
    () async {
      final locale = basicLocaleListResolution([
        const Locale('fa', 'IR'),
      ], AppLocale.supportedLocales);
      expect(locale.languageCode, 'fa');
      AppLocale.resolved(locale);
      expect(AppLocale.spotifyLanguage, 'fa');
      final strings = await AppLocalizations.delegate.load(locale);
      expect(strings.appTitle, 'میلاد موزیک');
      expect(strings.settingsLanguageFa, 'فارسی');
      // Unsupported system languages fall back to Persian (first supported).
      final fallback = basicLocaleListResolution([
        const Locale('de', 'DE'),
      ], AppLocale.supportedLocales);
      expect(fallback.languageCode, 'fa');
      AppLocale.resolved(const Locale('fa'));
    },
  );

  test('Persian persists and Chinese is no longer a supported language', () {
    final prefs = AppPreferences.defaults.copyWith(
      language: AppLanguage.fa,
      lyricsExcludedLanguages: ['zh-Hans', 'zh-Hant'],
    );
    final restored = AppPreferences.fromJson(prefs.toJson());
    expect(restored.language, AppLanguage.fa);
    expect(restored.lyricsExcludedLanguages, ['zh-Hans', 'zh-Hant']);
    expect(AppLocale.localeFor(AppLanguage.fa), const Locale('fa'));
    expect(
      AppLocale.supportedLocales.map((l) => l.languageCode),
      isNot(contains('zh')),
    );
    // An old saved Chinese preference falls back to the new default.
    final old = Map<String, dynamic>.from(prefs.toJson())..['language'] = 'zh';
    expect(AppPreferences.fromJson(old).language, AppLanguage.fa);
  });
}
