import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fa'),
    Locale('ja'),
  ];

  /// No description provided for @playbackRetryWaiting.
  ///
  /// In en, this message translates to:
  /// **'No connection. Retry {attempt}/{total} in {seconds} s'**
  String playbackRetryWaiting(int attempt, int total, int seconds);

  /// No description provided for @playbackRetryRunning.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting… Retry {attempt}/{total}'**
  String playbackRetryRunning(int attempt, int total);

  /// No description provided for @playbackRetryThrottled.
  ///
  /// In en, this message translates to:
  /// **'Spotify is limiting requests. Retry {attempt}/{total} in {seconds} s'**
  String playbackRetryThrottled(int attempt, int total, int seconds);

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Milad Music'**
  String get appTitle;

  /// No description provided for @shellBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get shellBack;

  /// No description provided for @shellForward.
  ///
  /// In en, this message translates to:
  /// **'Go forward'**
  String get shellForward;

  /// No description provided for @shellHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get shellHome;

  /// No description provided for @shellSearchShortcut.
  ///
  /// In en, this message translates to:
  /// **'Ctrl K'**
  String get shellSearchShortcut;

  /// No description provided for @shellAccountMenu.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get shellAccountMenu;

  /// No description provided for @shellCollapseLibrary.
  ///
  /// In en, this message translates to:
  /// **'Collapse Your Library'**
  String get shellCollapseLibrary;

  /// No description provided for @shellExpandLibrary.
  ///
  /// In en, this message translates to:
  /// **'Expand Your Library'**
  String get shellExpandLibrary;

  /// No description provided for @shellPlaybackStatus.
  ///
  /// In en, this message translates to:
  /// **'Playback status'**
  String get shellPlaybackStatus;

  /// No description provided for @shellHidePanel.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get shellHidePanel;

  /// No description provided for @shellAboutArtist.
  ///
  /// In en, this message translates to:
  /// **'About the artist'**
  String get shellAboutArtist;

  /// No description provided for @shellMonthlyFollowers.
  ///
  /// In en, this message translates to:
  /// **'{count} followers'**
  String shellMonthlyFollowers(Object count);

  /// No description provided for @shellSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to see your library'**
  String get shellSignInTitle;

  /// No description provided for @shellSignInMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved playlists, albums and artists will show up here.'**
  String get shellSignInMessage;

  /// No description provided for @shellSignIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get shellSignIn;

  /// No description provided for @windowMinimize.
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get windowMinimize;

  /// No description provided for @windowMaximize.
  ///
  /// In en, this message translates to:
  /// **'Maximize'**
  String get windowMaximize;

  /// No description provided for @windowRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get windowRestore;

  /// No description provided for @windowClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get windowClose;

  /// No description provided for @menuPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get menuPlayback;

  /// No description provided for @menuNavigate.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get menuNavigate;

  /// No description provided for @menuEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get menuEdit;

  /// No description provided for @menuUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get menuUndo;

  /// No description provided for @menuRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get menuRedo;

  /// No description provided for @menuCut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get menuCut;

  /// No description provided for @menuCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get menuCopy;

  /// No description provided for @menuPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get menuPaste;

  /// No description provided for @menuSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get menuSelectAll;

  /// No description provided for @menuWindow.
  ///
  /// In en, this message translates to:
  /// **'Window'**
  String get menuWindow;

  /// No description provided for @menuSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings…'**
  String get menuSettings;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get commonCreate;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get commonLoadMore;

  /// No description provided for @commonMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get commonMoreOptions;

  /// No description provided for @commonShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get commonShowAll;

  /// No description provided for @commonSeeMore.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get commonSeeMore;

  /// No description provided for @commonShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get commonShowLess;

  /// No description provided for @commonSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get commonSettings;

  /// No description provided for @commonShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// No description provided for @subtitleJoin.
  ///
  /// In en, this message translates to:
  /// **'{first} • {second}'**
  String subtitleJoin(Object first, Object second);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Your Library'**
  String get navLibrary;

  /// No description provided for @typeTrack.
  ///
  /// In en, this message translates to:
  /// **'Song'**
  String get typeTrack;

  /// No description provided for @typeArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get typeArtist;

  /// No description provided for @typePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Playlist'**
  String get typePlaylist;

  /// No description provided for @typePodcast.
  ///
  /// In en, this message translates to:
  /// **'Podcast'**
  String get typePodcast;

  /// No description provided for @podcastEpisodeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode} other{{count} episodes}}'**
  String podcastEpisodeCount(int count);

  /// No description provided for @podcastPlayed.
  ///
  /// In en, this message translates to:
  /// **'Played'**
  String get podcastPlayed;

  /// No description provided for @podcastResumeFrom.
  ///
  /// In en, this message translates to:
  /// **'At {position}'**
  String podcastResumeFrom(String position);

  /// No description provided for @podcastEmpty.
  ///
  /// In en, this message translates to:
  /// **'No episodes yet'**
  String get podcastEmpty;

  /// No description provided for @podcastLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the show. Check your connection and try again'**
  String get podcastLoadFailed;

  /// No description provided for @typeAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get typeAlbum;

  /// No description provided for @typeSingle.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get typeSingle;

  /// No description provided for @typeCompilation.
  ///
  /// In en, this message translates to:
  /// **'Compilation'**
  String get typeCompilation;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get filterMusic;

  /// No description provided for @filterPodcasts.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get filterPodcasts;

  /// No description provided for @filterSongs.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get filterSongs;

  /// No description provided for @filterArtists.
  ///
  /// In en, this message translates to:
  /// **'Artists'**
  String get filterArtists;

  /// No description provided for @filterPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get filterPlaylists;

  /// No description provided for @filterAlbums.
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get filterAlbums;

  /// No description provided for @songCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 song} other{{count} songs}}'**
  String songCount(num count);

  /// No description provided for @songCountLoaded.
  ///
  /// In en, this message translates to:
  /// **'{count} loaded'**
  String songCountLoaded(Object count);

  /// No description provided for @followerCount.
  ///
  /// In en, this message translates to:
  /// **'{count} followers'**
  String followerCount(Object count);

  /// No description provided for @durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr {minutes} min'**
  String durationHoursMinutes(Object hours, Object minutes);

  /// No description provided for @durationMinutesSeconds.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min {seconds} sec'**
  String durationMinutesSeconds(Object minutes, Object seconds);

  /// No description provided for @countAndDuration.
  ///
  /// In en, this message translates to:
  /// **'{count}, {duration}'**
  String countAndDuration(Object count, Object duration);

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @likedSongs.
  ///
  /// In en, this message translates to:
  /// **'Liked Songs'**
  String get likedSongs;

  /// No description provided for @likedSongsDescription.
  ///
  /// In en, this message translates to:
  /// **'All your favorite songs in one place.'**
  String get likedSongsDescription;

  /// No description provided for @playlistPlayingCachedCopy.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh this playlist. Playing the saved copy.'**
  String get playlistPlayingCachedCopy;

  /// No description provided for @likeAdd.
  ///
  /// In en, this message translates to:
  /// **'Save to Liked Songs'**
  String get likeAdd;

  /// No description provided for @likeRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from Liked Songs'**
  String get likeRemove;

  /// No description provided for @libraryAdd.
  ///
  /// In en, this message translates to:
  /// **'Save to Your Library'**
  String get libraryAdd;

  /// No description provided for @libraryRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from Your Library'**
  String get libraryRemove;

  /// No description provided for @homeLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load recommendations'**
  String get homeLoadFailedTitle;

  /// No description provided for @homeLoadFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get homeLoadFailedMessage;

  /// No description provided for @authSessionExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired'**
  String get authSessionExpiredTitle;

  /// No description provided for @authSessionExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Spotify ended this login (for example, you logged out everywhere or changed your password). Please log in again.'**
  String get authSessionExpiredMessage;

  /// No description provided for @authSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Log in again'**
  String get authSignInAgain;

  /// No description provided for @homeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get homeEmptyTitle;

  /// No description provided for @homeEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Try another filter, or check back later.'**
  String get homeEmptyMessage;

  /// No description provided for @homeClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get homeClearFilter;

  /// No description provided for @homePodcastUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Podcasts aren\'t supported yet'**
  String get homePodcastUnsupported;

  /// No description provided for @homeTypePodcast.
  ///
  /// In en, this message translates to:
  /// **'Podcast'**
  String get homeTypePodcast;

  /// No description provided for @homeTypeEpisode.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get homeTypeEpisode;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'What do you want to listen to?'**
  String get searchHint;

  /// No description provided for @searchRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchRecent;

  /// No description provided for @searchClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get searchClearAll;

  /// No description provided for @searchBrowseAll.
  ///
  /// In en, this message translates to:
  /// **'Browse all'**
  String get searchBrowseAll;

  /// No description provided for @watchFeedDiscoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover something new'**
  String get watchFeedDiscoverTitle;

  /// No description provided for @watchFeedBadge.
  ///
  /// In en, this message translates to:
  /// **'Discovery'**
  String get watchFeedBadge;

  /// No description provided for @watchFeedPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused. Tap to resume'**
  String get watchFeedPaused;

  /// No description provided for @watchFeedMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get watchFeedMute;

  /// No description provided for @watchFeedUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get watchFeedUnmute;

  /// No description provided for @watchFeedMonthlyListeners.
  ///
  /// In en, this message translates to:
  /// **'{count} monthly listeners'**
  String watchFeedMonthlyListeners(String count);

  /// No description provided for @watchFeedEntityTooltip.
  ///
  /// In en, this message translates to:
  /// **'Explore {name} in short videos'**
  String watchFeedEntityTooltip(String name);

  /// No description provided for @searchCategoriesFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load categories'**
  String get searchCategoriesFailedTitle;

  /// No description provided for @searchCategoriesFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get searchCategoriesFailedMessage;

  /// No description provided for @searchFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load search results'**
  String get searchFailedTitle;

  /// No description provided for @searchFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again. Your loaded results will stay here.'**
  String get searchFailedMessage;

  /// No description provided for @searchNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results found for \"{query}\"'**
  String searchNoResultsTitle(Object query);

  /// No description provided for @searchNoResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check the spelling or search for something else.'**
  String get searchNoResultsMessage;

  /// No description provided for @searchFilterEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this category'**
  String get searchFilterEmptyTitle;

  /// No description provided for @searchFilterEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Try another filter to see more results.'**
  String get searchFilterEmptyMessage;

  /// No description provided for @searchCategoryMix.
  ///
  /// In en, this message translates to:
  /// **'{name} Mix'**
  String searchCategoryMix(Object name);

  /// No description provided for @searchCategoryMixDescription.
  ///
  /// In en, this message translates to:
  /// **'Best of {name} curated with fresh vibes.'**
  String searchCategoryMixDescription(Object name);

  /// No description provided for @librarySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search in Your Library'**
  String get librarySearchHint;

  /// No description provided for @libraryCloseSearch.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get libraryCloseSearch;

  /// No description provided for @libraryCreatePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Create playlist'**
  String get libraryCreatePlaylist;

  /// No description provided for @libraryClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get libraryClearFilter;

  /// No description provided for @librarySortRecent.
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get librarySortRecent;

  /// No description provided for @librarySortAlphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get librarySortAlphabetical;

  /// No description provided for @libraryListView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get libraryListView;

  /// No description provided for @libraryGridView.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get libraryGridView;

  /// No description provided for @libraryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get libraryEmptyTitle;

  /// No description provided for @libraryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved playlists, artists and albums will show up here.'**
  String get libraryEmptyMessage;

  /// No description provided for @libraryNewPlaylistName.
  ///
  /// In en, this message translates to:
  /// **'My Playlist #{number}'**
  String libraryNewPlaylistName(Object number);

  /// No description provided for @playlistDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete playlist'**
  String get playlistDelete;

  /// No description provided for @playlistLikedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Songs you like will appear here.\nSave songs by tapping the heart icon.'**
  String get playlistLikedEmpty;

  /// No description provided for @playlistOwnEmpty.
  ///
  /// In en, this message translates to:
  /// **'Let\'s find something for your playlist.\nUse \"Add to playlist\" from any song\'s menu.'**
  String get playlistOwnEmpty;

  /// No description provided for @playlistEmpty.
  ///
  /// In en, this message translates to:
  /// **'This playlist is empty.'**
  String get playlistEmpty;

  /// No description provided for @albumNoTracks.
  ///
  /// In en, this message translates to:
  /// **'No tracks available for this album.'**
  String get albumNoTracks;

  /// No description provided for @albumMoreBy.
  ///
  /// In en, this message translates to:
  /// **'More by {name}'**
  String albumMoreBy(Object name);

  /// No description provided for @artistPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get artistPopular;

  /// No description provided for @artistNoPopular.
  ///
  /// In en, this message translates to:
  /// **'No popular tracks yet.'**
  String get artistNoPopular;

  /// No description provided for @artistNoAlbums.
  ///
  /// In en, this message translates to:
  /// **'No albums available yet.'**
  String get artistNoAlbums;

  /// No description provided for @artistNoSongs.
  ///
  /// In en, this message translates to:
  /// **'No songs available yet.'**
  String get artistNoSongs;

  /// No description provided for @artistDiscography.
  ///
  /// In en, this message translates to:
  /// **'Discography'**
  String get artistDiscography;

  /// No description provided for @artistFollow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get artistFollow;

  /// No description provided for @artistFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get artistFollowing;

  /// No description provided for @artistLatestRelease.
  ///
  /// In en, this message translates to:
  /// **'Latest Release'**
  String get artistLatestRelease;

  /// No description provided for @artistAlbums.
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get artistAlbums;

  /// No description provided for @artistSingles.
  ///
  /// In en, this message translates to:
  /// **'Singles & EPs'**
  String get artistSingles;

  /// No description provided for @artistRelated.
  ///
  /// In en, this message translates to:
  /// **'Fans Also Like'**
  String get artistRelated;

  /// No description provided for @artistAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get artistAbout;

  /// No description provided for @artistGoToRadio.
  ///
  /// In en, this message translates to:
  /// **'Go to artist radio'**
  String get artistGoToRadio;

  /// No description provided for @artistFeaturing.
  ///
  /// In en, this message translates to:
  /// **'Featuring {name}'**
  String artistFeaturing(Object name);

  /// No description provided for @artistDiscoveredOn.
  ///
  /// In en, this message translates to:
  /// **'Discovered on'**
  String get artistDiscoveredOn;

  /// No description provided for @artistRadioUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No artist radio available for this artist'**
  String get artistRadioUnavailable;

  /// No description provided for @artistRadioFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the artist radio. Try again later.'**
  String get artistRadioFailed;

  /// No description provided for @artistMonthlyListeners.
  ///
  /// In en, this message translates to:
  /// **'{count} monthly listeners'**
  String artistMonthlyListeners(Object count);

  /// No description provided for @playingFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM PLAYLIST'**
  String get playingFromPlaylist;

  /// No description provided for @playingFromAlbum.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM ALBUM'**
  String get playingFromAlbum;

  /// No description provided for @playingFromArtist.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM ARTIST'**
  String get playingFromArtist;

  /// No description provided for @playingFromSearch.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM SEARCH'**
  String get playingFromSearch;

  /// No description provided for @playingFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM YOUR LIBRARY'**
  String get playingFromLibrary;

  /// No description provided for @playingSong.
  ///
  /// In en, this message translates to:
  /// **'PLAYING SONG'**
  String get playingSong;

  /// No description provided for @playingFromPodcast.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM PODCAST'**
  String get playingFromPodcast;

  /// No description provided for @playingFromRadio.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM RADIO'**
  String get playingFromRadio;

  /// No description provided for @playingFromQueue.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM QUEUE'**
  String get playingFromQueue;

  /// No description provided for @playingFromFeed.
  ///
  /// In en, this message translates to:
  /// **'PLAYING FROM DISCOVERY'**
  String get playingFromFeed;

  /// No description provided for @playingAutoplay.
  ///
  /// In en, this message translates to:
  /// **'RECOMMENDED FOR YOU'**
  String get playingAutoplay;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlaying;

  /// No description provided for @openNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Open Now Playing'**
  String get openNowPlaying;

  /// No description provided for @playerNothingPlayingTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing playing'**
  String get playerNothingPlayingTitle;

  /// No description provided for @playerNothingPlayingMessage.
  ///
  /// In en, this message translates to:
  /// **'Pick a song, album or playlist to start listening.'**
  String get playerNothingPlayingMessage;

  /// No description provided for @playerIdleHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing playing — pick something to listen to'**
  String get playerIdleHint;

  /// No description provided for @playerThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Listening on this device'**
  String get playerThisDevice;

  /// No description provided for @playerShuffleOn.
  ///
  /// In en, this message translates to:
  /// **'Enable shuffle'**
  String get playerShuffleOn;

  /// No description provided for @playerShuffleOff.
  ///
  /// In en, this message translates to:
  /// **'Disable shuffle'**
  String get playerShuffleOff;

  /// No description provided for @playerRepeatOn.
  ///
  /// In en, this message translates to:
  /// **'Enable repeat'**
  String get playerRepeatOn;

  /// No description provided for @playerRepeatOneOn.
  ///
  /// In en, this message translates to:
  /// **'Enable repeat one'**
  String get playerRepeatOneOn;

  /// No description provided for @playerRepeatOff.
  ///
  /// In en, this message translates to:
  /// **'Disable repeat'**
  String get playerRepeatOff;

  /// No description provided for @playerNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get playerNext;

  /// No description provided for @playerPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get playerPrevious;

  /// No description provided for @playerMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get playerMute;

  /// No description provided for @playerUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get playerUnmute;

  /// No description provided for @playerLyricsFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Full-screen lyrics'**
  String get playerLyricsFullscreen;

  /// No description provided for @playerSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe the artwork to change songs'**
  String get playerSwipeHint;

  /// No description provided for @playbackErrorSignIn.
  ///
  /// In en, this message translates to:
  /// **'Log in to play music'**
  String get playbackErrorSignIn;

  /// No description provided for @playbackErrorWebSignIn.
  ///
  /// In en, this message translates to:
  /// **'Full-track playback requires a Web login first'**
  String get playbackErrorWebSignIn;

  /// No description provided for @webLoginAction.
  ///
  /// In en, this message translates to:
  /// **'Web login'**
  String get webLoginAction;

  /// No description provided for @webLoginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Web login complete — full-track playback is ready'**
  String get webLoginSuccess;

  /// No description provided for @playbackErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'\"{track}\" isn\'t available right now'**
  String playbackErrorUnavailable(Object track);

  /// No description provided for @playbackErrorSkipped.
  ///
  /// In en, this message translates to:
  /// **'\"{track}\" isn\'t available right now, skipped'**
  String playbackErrorSkipped(Object track);

  /// No description provided for @playbackErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load \"{track}\". Check your connection.'**
  String playbackErrorNetwork(Object track);

  /// No description provided for @playbackErrorThrottled.
  ///
  /// In en, this message translates to:
  /// **'Spotify is limiting requests, so \"{track}\" couldn\'t play. Try again in a few minutes.'**
  String playbackErrorThrottled(Object track);

  /// No description provided for @playbackErrorRegionBlocked.
  ///
  /// In en, this message translates to:
  /// **'Your network exits in mainland China, where Spotify doesn\'t work. Switch to an overseas node and try again'**
  String get playbackErrorRegionBlocked;

  /// No description provided for @regionCheckSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Network region check'**
  String get regionCheckSectionTitle;

  /// No description provided for @regionCheckSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm where your network exits before logging in or playing; mainland China stops the list'**
  String get regionCheckSectionSubtitle;

  /// No description provided for @regionCheckEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable region check'**
  String get regionCheckEnabled;

  /// No description provided for @regionCheckEnabledHint.
  ///
  /// In en, this message translates to:
  /// **'When off, no check runs at all and neither login nor playback is blocked'**
  String get regionCheckEnabledHint;

  /// No description provided for @regionCheckOnNetworkChange.
  ///
  /// In en, this message translates to:
  /// **'Re-check when the network changes'**
  String get regionCheckOnNetworkChange;

  /// No description provided for @regionCheckOnNetworkChangeHint.
  ///
  /// In en, this message translates to:
  /// **'Detect again after switching Wi-Fi or proxy; when off, the last result is reused until launch'**
  String get regionCheckOnNetworkChangeHint;

  /// No description provided for @regionCheckSkipThisRun.
  ///
  /// In en, this message translates to:
  /// **'Skip checks until next launch'**
  String get regionCheckSkipThisRun;

  /// No description provided for @regionCheckSkipThisRunHint.
  ///
  /// In en, this message translates to:
  /// **'Applies to this run only; detection resumes on the next launch'**
  String get regionCheckSkipThisRunHint;

  /// No description provided for @playbackErrorRegionSkipAction.
  ///
  /// In en, this message translates to:
  /// **'Skip this time'**
  String get playbackErrorRegionSkipAction;

  /// No description provided for @playbackErrorWidevine.
  ///
  /// In en, this message translates to:
  /// **'Can\'t decrypt \"{track}\": Widevine DRM is unavailable on this device'**
  String playbackErrorWidevine(Object track);

  /// No description provided for @playbackErrorFairPlay.
  ///
  /// In en, this message translates to:
  /// **'Can\'t decrypt \"{track}\": this device couldn\'t create a FairPlay session'**
  String playbackErrorFairPlay(Object track);

  /// No description provided for @playbackErrorAutoPaused.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{A song could not be played, so playback was paused} other{{count} songs in a row could not be played, so playback was paused}}'**
  String playbackErrorAutoPaused(num count);

  /// No description provided for @detailSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Log in to see what\'s here'**
  String get detailSignInRequired;

  /// No description provided for @detailLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this. Check your connection and try again.'**
  String get detailLoadFailed;

  /// No description provided for @queueTitle.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get queueTitle;

  /// No description provided for @queueNextInQueue.
  ///
  /// In en, this message translates to:
  /// **'Next in queue'**
  String get queueNextInQueue;

  /// No description provided for @queueClear.
  ///
  /// In en, this message translates to:
  /// **'Clear queue'**
  String get queueClear;

  /// No description provided for @queueNextUp.
  ///
  /// In en, this message translates to:
  /// **'Next up'**
  String get queueNextUp;

  /// No description provided for @queueNextFrom.
  ///
  /// In en, this message translates to:
  /// **'Next from: {name}'**
  String queueNextFrom(Object name);

  /// No description provided for @queueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing queued up next'**
  String get queueEmpty;

  /// No description provided for @lyricsTitle.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get lyricsTitle;

  /// No description provided for @lyricsNotPlaying.
  ///
  /// In en, this message translates to:
  /// **'Not playing'**
  String get lyricsNotPlaying;

  /// No description provided for @lyricsNothingPlayingMessage.
  ///
  /// In en, this message translates to:
  /// **'Play a song to see its lyrics here.'**
  String get lyricsNothingPlayingMessage;

  /// No description provided for @lyricsUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Lyrics aren\'t available'**
  String get lyricsUnavailableTitle;

  /// No description provided for @lyricsUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'We don\'t have lyrics for this song yet.\nEnjoy the music!'**
  String get lyricsUnavailableMessage;

  /// No description provided for @lyricsUnsynced.
  ///
  /// In en, this message translates to:
  /// **'These lyrics aren\'t synced to the song yet.'**
  String get lyricsUnsynced;

  /// No description provided for @lyricsFromLrclib.
  ///
  /// In en, this message translates to:
  /// **'Lyrics from LRCLIB'**
  String get lyricsFromLrclib;

  /// No description provided for @lyricsFromQqMusic.
  ///
  /// In en, this message translates to:
  /// **'Lyrics from QQ Music'**
  String get lyricsFromQqMusic;

  /// No description provided for @lyricsFromNetease.
  ///
  /// In en, this message translates to:
  /// **'Lyrics from NetEase Music'**
  String get lyricsFromNetease;

  /// No description provided for @lyricsFromAmllTtml.
  ///
  /// In en, this message translates to:
  /// **'Lyrics from AMLL TTML'**
  String get lyricsFromAmllTtml;

  /// No description provided for @lyricsFromSpotify.
  ///
  /// In en, this message translates to:
  /// **'Lyrics from Spotify'**
  String get lyricsFromSpotify;

  /// No description provided for @lyricsImmersive.
  ///
  /// In en, this message translates to:
  /// **'Immersive lyrics'**
  String get lyricsImmersive;

  /// No description provided for @lyricsExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand lyrics'**
  String get lyricsExpand;

  /// No description provided for @lyricsCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse lyrics'**
  String get lyricsCollapse;

  /// No description provided for @lyricsExitImmersive.
  ///
  /// In en, this message translates to:
  /// **'Exit lyrics (Esc)'**
  String get lyricsExitImmersive;

  /// No description provided for @lyricsFillScreen.
  ///
  /// In en, this message translates to:
  /// **'Fill the screen (F11)'**
  String get lyricsFillScreen;

  /// No description provided for @lyricsFillWindow.
  ///
  /// In en, this message translates to:
  /// **'Fit to window (F11)'**
  String get lyricsFillWindow;

  /// No description provided for @lyricsPinControls.
  ///
  /// In en, this message translates to:
  /// **'Pin controls (don\'t auto-hide)'**
  String get lyricsPinControls;

  /// No description provided for @lyricsUnpinControls.
  ///
  /// In en, this message translates to:
  /// **'Unpin controls'**
  String get lyricsUnpinControls;

  /// No description provided for @deviceConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to a device'**
  String get deviceConnectTitle;

  /// No description provided for @deviceConnectShort.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get deviceConnectShort;

  /// No description provided for @deviceConnectDescription.
  ///
  /// In en, this message translates to:
  /// **'Spotify Connect allows you to seamlessly stream to your PC, phone, or smart speakers.'**
  String get deviceConnectDescription;

  /// No description provided for @deviceCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current Listening Device'**
  String get deviceCurrent;

  /// No description provided for @deviceSpotifyConnect.
  ///
  /// In en, this message translates to:
  /// **'Spotify Connect'**
  String get deviceSpotifyConnect;

  /// No description provided for @connectThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get connectThisDevice;

  /// No description provided for @connectTakeOver.
  ///
  /// In en, this message translates to:
  /// **'Continue playing here'**
  String get connectTakeOver;

  /// No description provided for @connectPlayingOn.
  ///
  /// In en, this message translates to:
  /// **'Playing on {device}'**
  String connectPlayingOn(Object device);

  /// No description provided for @connectOtherDevices.
  ///
  /// In en, this message translates to:
  /// **'Select another device'**
  String get connectOtherDevices;

  /// No description provided for @connectNoDevices.
  ///
  /// In en, this message translates to:
  /// **'No other devices found'**
  String get connectNoDevices;

  /// No description provided for @connectNoDevicesHint.
  ///
  /// In en, this message translates to:
  /// **'Open Spotify on a phone, computer or speaker logged in to the same account'**
  String get connectNoDevicesHint;

  /// No description provided for @connectUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Log in with the desktop method to control Spotify on your other devices'**
  String get connectUnavailable;

  /// No description provided for @connectConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to Spotify Connect…'**
  String get connectConnecting;

  /// No description provided for @connectOffline.
  ///
  /// In en, this message translates to:
  /// **'Connection lost, retrying…'**
  String get connectOffline;

  /// No description provided for @connectSameNetwork.
  ///
  /// In en, this message translates to:
  /// **'Same network'**
  String get connectSameNetwork;

  /// No description provided for @connectCommandFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work: free accounts may not support this remote action'**
  String get connectCommandFailed;

  /// No description provided for @connectVolumeUnsupported.
  ///
  /// In en, this message translates to:
  /// **'{device} doesn\'t support remote volume control'**
  String connectVolumeUnsupported(String device);

  /// No description provided for @connectVolume.
  ///
  /// In en, this message translates to:
  /// **'Device volume'**
  String get connectVolume;

  /// No description provided for @trackAddToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to playlist'**
  String get trackAddToPlaylist;

  /// No description provided for @trackAddToQueue.
  ///
  /// In en, this message translates to:
  /// **'Add to queue'**
  String get trackAddToQueue;

  /// No description provided for @trackGoToAlbum.
  ///
  /// In en, this message translates to:
  /// **'Go to album'**
  String get trackGoToAlbum;

  /// No description provided for @trackGoToRadio.
  ///
  /// In en, this message translates to:
  /// **'Go to song radio'**
  String get trackGoToRadio;

  /// No description provided for @trackViewCredits.
  ///
  /// In en, this message translates to:
  /// **'View credits'**
  String get trackViewCredits;

  /// No description provided for @creditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get creditsTitle;

  /// No description provided for @creditsSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get creditsSources;

  /// No description provided for @creditsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No credits available for this song'**
  String get creditsEmpty;

  /// No description provided for @radioUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No song radio available for this song'**
  String get radioUnavailable;

  /// No description provided for @trackGoToArtist.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Go to artist} other{Go to artists}}'**
  String trackGoToArtist(num count);

  /// No description provided for @trackNewPlaylist.
  ///
  /// In en, this message translates to:
  /// **'New playlist'**
  String get trackNewPlaylist;

  /// No description provided for @trackQuickAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get trackQuickAdd;

  /// No description provided for @trackQuickLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get trackQuickLike;

  /// No description provided for @trackQuickLiked.
  ///
  /// In en, this message translates to:
  /// **'Liked'**
  String get trackQuickLiked;

  /// No description provided for @toastLikeAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to Liked Songs'**
  String get toastLikeAdded;

  /// No description provided for @toastLikeRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from Liked Songs'**
  String get toastLikeRemoved;

  /// No description provided for @toastAddedToQueue.
  ///
  /// In en, this message translates to:
  /// **'Added to queue'**
  String get toastAddedToQueue;

  /// No description provided for @shareCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get shareCopyLink;

  /// No description provided for @shareCopyUri.
  ///
  /// In en, this message translates to:
  /// **'Copy URI'**
  String get shareCopyUri;

  /// No description provided for @shareOpenWeb.
  ///
  /// In en, this message translates to:
  /// **'Open web'**
  String get shareOpenWeb;

  /// No description provided for @shareCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get shareCopied;

  /// No description provided for @shareEmbedTitle.
  ///
  /// In en, this message translates to:
  /// **'Embed'**
  String get shareEmbedTitle;

  /// No description provided for @shareEmbedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paste into your page\'s HTML to show a Spotify player'**
  String get shareEmbedSubtitle;

  /// No description provided for @shareEmbedStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get shareEmbedStandard;

  /// No description provided for @shareEmbedCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get shareEmbedCompact;

  /// No description provided for @shareEmbedDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get shareEmbedDark;

  /// No description provided for @shareEmbedCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get shareEmbedCopy;

  /// No description provided for @shareEmbedUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The system WebView is unavailable. You can still copy the embed code below.'**
  String get shareEmbedUnavailable;

  /// No description provided for @shareEmbedFailed.
  ///
  /// In en, this message translates to:
  /// **'The Spotify embed could not load. Check your connection and retry.'**
  String get shareEmbedFailed;

  /// No description provided for @toastAddedTo.
  ///
  /// In en, this message translates to:
  /// **'Added to {name}'**
  String toastAddedTo(Object name);

  /// No description provided for @toastAddToPlaylistFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add to {name}. Try again later.'**
  String toastAddToPlaylistFailed(Object name);

  /// No description provided for @toastAlreadyIn.
  ///
  /// In en, this message translates to:
  /// **'Already in {name}'**
  String toastAlreadyIn(Object name);

  /// No description provided for @createPlaylistTitle.
  ///
  /// In en, this message translates to:
  /// **'Give your playlist a name'**
  String get createPlaylistTitle;

  /// No description provided for @createPlaylistHint.
  ///
  /// In en, this message translates to:
  /// **'Playlist name'**
  String get createPlaylistHint;

  /// No description provided for @createPlaylistDefaultName.
  ///
  /// In en, this message translates to:
  /// **'My Playlist'**
  String get createPlaylistDefaultName;

  /// No description provided for @settingsAppearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearanceSection;

  /// No description provided for @settingsThemeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeMode;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsPureBlack.
  ///
  /// In en, this message translates to:
  /// **'Pure black'**
  String get settingsPureBlack;

  /// No description provided for @settingsPureBlackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use true black in dark mode to save power on OLED screens'**
  String get settingsPureBlackSubtitle;

  /// No description provided for @settingsAccentSection.
  ///
  /// In en, this message translates to:
  /// **'Accent colour'**
  String get settingsAccentSection;

  /// No description provided for @settingsAccentCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom colour'**
  String get settingsAccentCustom;

  /// No description provided for @settingsDynamicAccent.
  ///
  /// In en, this message translates to:
  /// **'Match album artwork'**
  String get settingsDynamicAccent;

  /// No description provided for @settingsDynamicAccentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The accent follows the artwork of what\'s playing'**
  String get settingsDynamicAccentSubtitle;

  /// No description provided for @settingsGlassSection.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get settingsGlassSection;

  /// No description provided for @settingsGlassPreview.
  ///
  /// In en, this message translates to:
  /// **'Glass preview'**
  String get settingsGlassPreview;

  /// No description provided for @settingsGlassBlur.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get settingsGlassBlur;

  /// No description provided for @settingsGlassOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get settingsGlassOpacity;

  /// No description provided for @settingsGlassMaterial.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get settingsGlassMaterial;

  /// No description provided for @settingsGlassMaterialLiquid.
  ///
  /// In en, this message translates to:
  /// **'MD3E'**
  String get settingsGlassMaterialLiquid;

  /// No description provided for @settingsGlassMaterialHyper.
  ///
  /// In en, this message translates to:
  /// **'Soft-light glass (Beta)'**
  String get settingsGlassMaterialHyper;

  /// No description provided for @settingsHyperGlassPreview.
  ///
  /// In en, this message translates to:
  /// **'Soft-light glass'**
  String get settingsHyperGlassPreview;

  /// No description provided for @settingsHyperBlurPreview.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get settingsHyperBlurPreview;

  /// No description provided for @settingsHyperGlassNote.
  ///
  /// In en, this message translates to:
  /// **'Soft-light glass (Beta): menus, dialogs, bottom sheets, toasts, the bottom bar and the player use HyperOS materials. Shaders are compiled in the background after launch.'**
  String get settingsHyperGlassNote;

  /// No description provided for @settingsTextShapeSection.
  ///
  /// In en, this message translates to:
  /// **'Text & shape'**
  String get settingsTextShapeSection;

  /// No description provided for @settingsFontScale.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get settingsFontScale;

  /// No description provided for @settingsFontPreview.
  ///
  /// In en, this message translates to:
  /// **'The brightest star in the night sky'**
  String get settingsFontPreview;

  /// No description provided for @settingsCornerStyle.
  ///
  /// In en, this message translates to:
  /// **'Corners'**
  String get settingsCornerStyle;

  /// No description provided for @settingsCornerRounded.
  ///
  /// In en, this message translates to:
  /// **'Rounded'**
  String get settingsCornerRounded;

  /// No description provided for @settingsCornerStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get settingsCornerStandard;

  /// No description provided for @settingsCornerSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get settingsCornerSquare;

  /// No description provided for @settingsPlaybackSection.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get settingsPlaybackSection;

  /// No description provided for @settingsAutoplay.
  ///
  /// In en, this message translates to:
  /// **'Autoplay'**
  String get settingsAutoplay;

  /// No description provided for @settingsAutoplaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'When your music ends, keep playing similar songs'**
  String get settingsAutoplaySubtitle;

  /// No description provided for @settingsGestureSection.
  ///
  /// In en, this message translates to:
  /// **'Swipe gestures'**
  String get settingsGestureSection;

  /// No description provided for @settingsCategoryAccount.
  ///
  /// In en, this message translates to:
  /// **'Account & Connect'**
  String get settingsCategoryAccount;

  /// No description provided for @settingsCategoryPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback & lyrics'**
  String get settingsCategoryPlayback;

  /// No description provided for @settingsCategoryAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance & language'**
  String get settingsCategoryAppearance;

  /// No description provided for @settingsCategoryStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage & backup'**
  String get settingsCategoryStorage;

  /// No description provided for @settingsCategoryStartup.
  ///
  /// In en, this message translates to:
  /// **'Startup & shortcuts'**
  String get settingsCategoryStartup;

  /// No description provided for @settingsCategoryAbout.
  ///
  /// In en, this message translates to:
  /// **'App info'**
  String get settingsCategoryAbout;

  /// No description provided for @settingsSmartPrevious.
  ///
  /// In en, this message translates to:
  /// **'Smart previous'**
  String get settingsSmartPrevious;

  /// No description provided for @settingsSmartPreviousSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Within the first 3.5 seconds, Previous goes to the previous song; after that it restarts the current song'**
  String get settingsSmartPreviousSubtitle;

  /// No description provided for @settingsSwipePlayNext.
  ///
  /// In en, this message translates to:
  /// **'Swipe right to play next'**
  String get settingsSwipePlayNext;

  /// No description provided for @settingsSwipePlayNextSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe a song right in playlists and albums to play it next'**
  String get settingsSwipePlayNextSubtitle;

  /// No description provided for @settingsSwipeLibrary.
  ///
  /// In en, this message translates to:
  /// **'Swipe left to add to library'**
  String get settingsSwipeLibrary;

  /// No description provided for @settingsSwipeLibrarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe a song left in playlists and albums to save it to or remove it from your Spotify Liked Songs'**
  String get settingsSwipeLibrarySubtitle;

  /// No description provided for @settingsLyricsKeepAwake.
  ///
  /// In en, this message translates to:
  /// **'Keep screen on for lyrics'**
  String get settingsLyricsKeepAwake;

  /// No description provided for @settingsLyricsKeepAwakeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The screen won\'t turn off while lyrics are open. Showing the same image for a long time can cause burn-in on OLED screens'**
  String get settingsLyricsKeepAwakeSubtitle;

  /// No description provided for @settingsLyricsKeepAwakeWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on for lyrics?'**
  String get settingsLyricsKeepAwakeWarningTitle;

  /// No description provided for @settingsLyricsKeepAwakeWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'While lyrics are open, the screen stays on and won\'t turn off by itself, which also uses more battery.\n\nOn OLED / AMOLED screens, showing the same image for a long time (such as the lyrics background or buttons) can leave a permanent ghost image, known as burn-in. Close the lyrics or lock your phone when you\'re not using it.'**
  String get settingsLyricsKeepAwakeWarningMessage;

  /// No description provided for @settingsLyricsKeepAwakeEnable.
  ///
  /// In en, this message translates to:
  /// **'Turn on anyway'**
  String get settingsLyricsKeepAwakeEnable;

  /// No description provided for @settingsLyricsRhythm.
  ///
  /// In en, this message translates to:
  /// **'Lyrics background follows the beat'**
  String get settingsLyricsRhythm;

  /// No description provided for @settingsLyricsRhythmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'While music plays, every beat lights up a new spot of the lyrics background in the cover\'s colors and swirls it along; when paused it flows freely as before'**
  String get settingsLyricsRhythmSubtitle;

  /// No description provided for @toastPlayNext.
  ///
  /// In en, this message translates to:
  /// **'Play Next'**
  String get toastPlayNext;

  /// No description provided for @settingsPauseAfterFailures.
  ///
  /// In en, this message translates to:
  /// **'Pause when songs keep failing'**
  String get settingsPauseAfterFailures;

  /// No description provided for @settingsPauseAfterFailuresSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Stop auto-skipping after 1 unplayable song} other{Stop auto-skipping after {count} unplayable songs in a row}}'**
  String settingsPauseAfterFailuresSubtitle(num count);

  /// No description provided for @settingsMotionSection.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get settingsMotionSection;

  /// No description provided for @settingsReduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsReduceMotion;

  /// No description provided for @settingsReduceMotionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turns off flowing backgrounds, transitions and hover animations'**
  String get settingsReduceMotionSubtitle;

  /// No description provided for @settingsIncreaseContrast.
  ///
  /// In en, this message translates to:
  /// **'Increase Contrast'**
  String get settingsIncreaseContrast;

  /// No description provided for @settingsIncreaseContrastSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Increase color contrast between foreground and background. Album pages use the normal background.'**
  String get settingsIncreaseContrastSubtitle;

  /// No description provided for @settingsPowerSaving.
  ///
  /// In en, this message translates to:
  /// **'Power saving'**
  String get settingsPowerSaving;

  /// No description provided for @settingsPowerSavingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Glass uses a frosted fill and the lyrics background stops flowing; lyric scrolling and effects stay'**
  String get settingsPowerSavingSubtitle;

  /// No description provided for @settingsFrameRate.
  ///
  /// In en, this message translates to:
  /// **'Frame rate limit'**
  String get settingsFrameRate;

  /// No description provided for @settingsFrameRateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lower values noticeably cut GPU usage; animation speed is unchanged'**
  String get settingsFrameRateSubtitle;

  /// No description provided for @settingsFrameRateFollow.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get settingsFrameRateFollow;

  /// No description provided for @settingsFrameRateCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get settingsFrameRateCustom;

  /// No description provided for @settingsFrameRateValue.
  ///
  /// In en, this message translates to:
  /// **'{fps} fps'**
  String settingsFrameRateValue(Object fps);

  /// No description provided for @settingsResetAppearance.
  ///
  /// In en, this message translates to:
  /// **'Reset appearance'**
  String get settingsResetAppearance;

  /// No description provided for @settingsCustomColorTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom accent colour'**
  String get settingsCustomColorTitle;

  /// No description provided for @settingsHue.
  ///
  /// In en, this message translates to:
  /// **'Hue'**
  String get settingsHue;

  /// No description provided for @settingsSaturation.
  ///
  /// In en, this message translates to:
  /// **'Saturation'**
  String get settingsSaturation;

  /// No description provided for @settingsBrightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get settingsBrightness;

  /// No description provided for @settingsLanguageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Also changes text provided by Spotify, such as home feed titles'**
  String get settingsLanguageSubtitle;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEn;

  /// No description provided for @settingsLanguageFa.
  ///
  /// In en, this message translates to:
  /// **'فارسی'**
  String get settingsLanguageFa;

  /// No description provided for @settingsStorageSection.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsStorageSection;

  /// No description provided for @settingsAudioCache.
  ///
  /// In en, this message translates to:
  /// **'Audio cache'**
  String get settingsAudioCache;

  /// No description provided for @settingsAudioCacheUsage.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit} used'**
  String settingsAudioCacheUsage(Object limit, Object used);

  /// No description provided for @settingsAudioCacheCalculating.
  ///
  /// In en, this message translates to:
  /// **'Calculating…'**
  String get settingsAudioCacheCalculating;

  /// No description provided for @settingsAudioCacheLimit.
  ///
  /// In en, this message translates to:
  /// **'Cache limit'**
  String get settingsAudioCacheLimit;

  /// No description provided for @settingsAudioCacheLimitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Songs you haven\'t played for the longest are removed first'**
  String get settingsAudioCacheLimitSubtitle;

  /// No description provided for @settingsClearAudioCache.
  ///
  /// In en, this message translates to:
  /// **'Clear audio cache'**
  String get settingsClearAudioCache;

  /// No description provided for @settingsClearAudioCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear audio cache?'**
  String get settingsClearAudioCacheTitle;

  /// No description provided for @settingsClearAudioCacheMessage.
  ///
  /// In en, this message translates to:
  /// **'Downloaded songs will be deleted and downloaded again when you play them. The song that\'s playing is kept.'**
  String get settingsClearAudioCacheMessage;

  /// No description provided for @settingsAudioCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Freed {size}'**
  String settingsAudioCacheCleared(Object size);

  /// No description provided for @settingsLyricsSection.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get settingsLyricsSection;

  /// No description provided for @settingsLyricsFocusPosition.
  ///
  /// In en, this message translates to:
  /// **'Current line position'**
  String get settingsLyricsFocusPosition;

  /// No description provided for @settingsLyricsFocusPositionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust the current line within the visible lyrics area. Higher values move it down.'**
  String get settingsLyricsFocusPositionSubtitle;

  /// No description provided for @lyricsTranslationFromNetease.
  ///
  /// In en, this message translates to:
  /// **'Translations from the NetEase Music community'**
  String get lyricsTranslationFromNetease;

  /// No description provided for @lyricsTranslationFromQqMusic.
  ///
  /// In en, this message translates to:
  /// **'Translations from QQ Music'**
  String get lyricsTranslationFromQqMusic;

  /// No description provided for @lyricsTranslationFromAmllTtml.
  ///
  /// In en, this message translates to:
  /// **'Translations from AMLL TTML'**
  String get lyricsTranslationFromAmllTtml;

  /// No description provided for @settingsLyricsSize.
  ///
  /// In en, this message translates to:
  /// **'Lyrics size'**
  String get settingsLyricsSize;

  /// No description provided for @settingsLyricsAlign.
  ///
  /// In en, this message translates to:
  /// **'Alignment'**
  String get settingsLyricsAlign;

  /// No description provided for @settingsLyricsAlignLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get settingsLyricsAlignLeft;

  /// No description provided for @settingsLyricsAlignCenter.
  ///
  /// In en, this message translates to:
  /// **'Centre'**
  String get settingsLyricsAlignCenter;

  /// No description provided for @settingsLyricsImmersiveScreen.
  ///
  /// In en, this message translates to:
  /// **'Full-screen lyrics fill the screen'**
  String get settingsLyricsImmersiveScreen;

  /// No description provided for @settingsLyricsImmersiveScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When off, they fill only the window. Press F11 in full-screen lyrics to switch'**
  String get settingsLyricsImmersiveScreenSubtitle;

  /// No description provided for @settingsLyricsFallback.
  ///
  /// In en, this message translates to:
  /// **'Fill in missing lyrics'**
  String get settingsLyricsFallback;

  /// No description provided for @settingsLyricsFallbackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When Spotify has no time-synced lyrics, get them from the open LRCLIB library in the song\'s original language'**
  String get settingsLyricsFallbackSubtitle;

  /// No description provided for @settingsLyricsSourceOrder.
  ///
  /// In en, this message translates to:
  /// **'Lyrics source priority'**
  String get settingsLyricsSourceOrder;

  /// No description provided for @settingsLyricsSourceOrderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drag the handle to reorder; sources higher up are tried first. Original lyrics and Chinese translations are both looked up across the sources in this order.'**
  String get settingsLyricsSourceOrderSubtitle;

  /// No description provided for @settingsLyricsSourceAmllTtml.
  ///
  /// In en, this message translates to:
  /// **'AMLL TTML'**
  String get settingsLyricsSourceAmllTtml;

  /// No description provided for @settingsLyricsSourceSpotify.
  ///
  /// In en, this message translates to:
  /// **'Spotify'**
  String get settingsLyricsSourceSpotify;

  /// No description provided for @settingsLyricsSourceQqMusic.
  ///
  /// In en, this message translates to:
  /// **'QQ Music'**
  String get settingsLyricsSourceQqMusic;

  /// No description provided for @settingsLyricsSourceNetease.
  ///
  /// In en, this message translates to:
  /// **'NetEase Music'**
  String get settingsLyricsSourceNetease;

  /// No description provided for @settingsLyricsSourceLrclib.
  ///
  /// In en, this message translates to:
  /// **'LRCLIB'**
  String get settingsLyricsSourceLrclib;

  /// No description provided for @settingsLyricsSourceRoleAmllTtml.
  ///
  /// In en, this message translates to:
  /// **'Word-by-word lyrics, translation & pronunciation'**
  String get settingsLyricsSourceRoleAmllTtml;

  /// No description provided for @settingsLyricsSourceRoleSpotify.
  ///
  /// In en, this message translates to:
  /// **'Original lyrics, built-in translation'**
  String get settingsLyricsSourceRoleSpotify;

  /// No description provided for @settingsLyricsSourceRoleLrclib.
  ///
  /// In en, this message translates to:
  /// **'Original lyrics and translation'**
  String get settingsLyricsSourceRoleLrclib;

  /// No description provided for @settingsLyricsSourceRoleCommunity.
  ///
  /// In en, this message translates to:
  /// **'Word-by-word lyrics, Chinese translation & pronunciation'**
  String get settingsLyricsSourceRoleCommunity;

  /// No description provided for @settingsLyricsSourceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Turned off in Fill in missing lyrics'**
  String get settingsLyricsSourceDisabled;

  /// No description provided for @settingsLyricsSourceDrag.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get settingsLyricsSourceDrag;

  /// No description provided for @settingsLyricsBilingual.
  ///
  /// In en, this message translates to:
  /// **'Community lyric translations'**
  String get settingsLyricsBilingual;

  /// No description provided for @settingsLyricsBilingualSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Preload Chinese translations from QQ Music, then NetEase, and finally LRCLIB when fallback is on. Taskbar lyrics use them too. Turning this off still allows manual and automatic searches. The song title and artist are sent to the sources.'**
  String get settingsLyricsBilingualSubtitle;

  /// No description provided for @settingsTaskbarLyricsSection.
  ///
  /// In en, this message translates to:
  /// **'Taskbar lyrics'**
  String get settingsTaskbarLyricsSection;

  /// No description provided for @settingsTaskbarLyrics.
  ///
  /// In en, this message translates to:
  /// **'Show lyrics on the taskbar'**
  String get settingsTaskbarLyrics;

  /// No description provided for @settingsTaskbarLyricsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shown on the left when taskbar icons are centered, or just left of the system tray when left-aligned; paused on vertical taskbars. Hover for playback controls, click to open Milad Music, right-click to reload lyrics'**
  String get settingsTaskbarLyricsSubtitle;

  /// No description provided for @settingsTaskbarLyricsColor.
  ///
  /// In en, this message translates to:
  /// **'Text color'**
  String get settingsTaskbarLyricsColor;

  /// No description provided for @settingsTaskbarLyricsCustomColor.
  ///
  /// In en, this message translates to:
  /// **'Custom color'**
  String get settingsTaskbarLyricsCustomColor;

  /// No description provided for @settingsTaskbarLyricsChangeColor.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get settingsTaskbarLyricsChangeColor;

  /// No description provided for @settingsTaskbarLyricsOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get settingsTaskbarLyricsOpacity;

  /// No description provided for @settingsTaskbarLyricsFontSize.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get settingsTaskbarLyricsFontSize;

  /// No description provided for @settingsHomeWidgetsSection.
  ///
  /// In en, this message translates to:
  /// **'Home screen widgets'**
  String get settingsHomeWidgetsSection;

  /// No description provided for @settingsHomeWidgetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On HyperOS, find Milad Music under Android widgets at the bottom of the widget list, or tap Add here to place one directly. Long-press to resize'**
  String get settingsHomeWidgetsSubtitle;

  /// No description provided for @homeWidgetNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now Playing bar'**
  String get homeWidgetNowPlaying;

  /// No description provided for @homeWidgetNowPlayingDesc.
  ///
  /// In en, this message translates to:
  /// **'Slim bar with artwork, title and previous / play / next; 4×1 by default'**
  String get homeWidgetNowPlayingDesc;

  /// No description provided for @homeWidgetAlbumCard.
  ///
  /// In en, this message translates to:
  /// **'Album card'**
  String get homeWidgetAlbumCard;

  /// No description provided for @homeWidgetAlbumCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Large artwork with colors picked from the cover; 4×2 by default'**
  String get homeWidgetAlbumCardDesc;

  /// No description provided for @homeWidgetCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get homeWidgetCover;

  /// No description provided for @homeWidgetCoverDesc.
  ///
  /// In en, this message translates to:
  /// **'Full-bleed artwork with a play button; 2×2 by default'**
  String get homeWidgetCoverDesc;

  /// No description provided for @homeWidgetUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get homeWidgetUpNext;

  /// No description provided for @homeWidgetUpNextDesc.
  ///
  /// In en, this message translates to:
  /// **'Current track and the queue; tap a row to play it; 4×3 by default'**
  String get homeWidgetUpNextDesc;

  /// No description provided for @homeWidgetAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get homeWidgetAdd;

  /// No description provided for @homeWidgetPinUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This launcher can\'t add widgets from apps. Long-press the home screen and add it from the widget list'**
  String get homeWidgetPinUnsupported;

  /// No description provided for @settingsCopyLog.
  ///
  /// In en, this message translates to:
  /// **'Copy diagnostic log'**
  String get settingsCopyLog;

  /// No description provided for @settingsCopyLogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paste it when reporting a problem; contains run records, no passwords'**
  String get settingsCopyLogSubtitle;

  /// No description provided for @settingsCopyLogDone.
  ///
  /// In en, this message translates to:
  /// **'Log copied to clipboard'**
  String get settingsCopyLogDone;

  /// No description provided for @settingsCopyLogEmpty.
  ///
  /// In en, this message translates to:
  /// **'No log yet'**
  String get settingsCopyLogEmpty;

  /// No description provided for @settingsExportLog.
  ///
  /// In en, this message translates to:
  /// **'Export diagnostic log'**
  String get settingsExportLog;

  /// No description provided for @settingsExportLogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save full runtime log as a .log or .txt file'**
  String get settingsExportLogSubtitle;

  /// No description provided for @settingsExportLogFormat.
  ///
  /// In en, this message translates to:
  /// **'Choose export format'**
  String get settingsExportLogFormat;

  /// No description provided for @settingsExportLogDone.
  ///
  /// In en, this message translates to:
  /// **'Log exported: {path}'**
  String settingsExportLogDone(String path);

  /// No description provided for @settingsExportLogFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to export log'**
  String get settingsExportLogFailed;

  /// No description provided for @taskbarLyricsColorAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get taskbarLyricsColorAuto;

  /// No description provided for @taskbarLyricsColorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get taskbarLyricsColorWhite;

  /// No description provided for @taskbarLyricsColorBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get taskbarLyricsColorBlack;

  /// No description provided for @taskbarLyricsColorAccent.
  ///
  /// In en, this message translates to:
  /// **'Accent'**
  String get taskbarLyricsColorAccent;

  /// No description provided for @taskbarLyricsColorCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get taskbarLyricsColorCustom;

  /// No description provided for @taskbarLyricsMenuOpen.
  ///
  /// In en, this message translates to:
  /// **'Open Milad Music'**
  String get taskbarLyricsMenuOpen;

  /// No description provided for @taskbarLyricsMenuRefetch.
  ///
  /// In en, this message translates to:
  /// **'Reload lyrics'**
  String get taskbarLyricsMenuRefetch;

  /// No description provided for @taskbarLyricsMenuDisable.
  ///
  /// In en, this message translates to:
  /// **'Turn off taskbar lyrics'**
  String get taskbarLyricsMenuDisable;

  /// No description provided for @taskbarLyricsPreviewLine1.
  ///
  /// In en, this message translates to:
  /// **'Lyrics scroll here as the song plays'**
  String get taskbarLyricsPreviewLine1;

  /// No description provided for @taskbarLyricsPreviewLine2.
  ///
  /// In en, this message translates to:
  /// **'Hover to skip or pause'**
  String get taskbarLyricsPreviewLine2;

  /// No description provided for @taskbarLyricsPreviewLine3.
  ///
  /// In en, this message translates to:
  /// **'Color and opacity apply instantly'**
  String get taskbarLyricsPreviewLine3;

  /// No description provided for @settingsOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsOff;

  /// No description provided for @settingsNormalize.
  ///
  /// In en, this message translates to:
  /// **'Normalize volume'**
  String get settingsNormalize;

  /// No description provided for @settingsNormalizeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Uses Spotify\'s loudness data to turn loud songs down to a consistent level'**
  String get settingsNormalizeSubtitle;

  /// No description provided for @settingsVolumeGain.
  ///
  /// In en, this message translates to:
  /// **'Volume gain'**
  String get settingsVolumeGain;

  /// No description provided for @settingsVolumeGainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on to lower the overall output when everything is too loud, for example on headphones'**
  String get settingsVolumeGainSubtitle;

  /// No description provided for @settingsVolumeGainAmount.
  ///
  /// In en, this message translates to:
  /// **'Gain amount'**
  String get settingsVolumeGainAmount;

  /// No description provided for @settingsDecibels.
  ///
  /// In en, this message translates to:
  /// **'{value} dB'**
  String settingsDecibels(Object value);

  /// No description provided for @settingsFade.
  ///
  /// In en, this message translates to:
  /// **'Fade between songs'**
  String get settingsFade;

  /// No description provided for @settingsFadeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fades out at the end of a song and fades the next one in'**
  String get settingsFadeSubtitle;

  /// No description provided for @settingsSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count} s'**
  String settingsSeconds(Object count);

  /// No description provided for @settingsStartupSection.
  ///
  /// In en, this message translates to:
  /// **'Startup'**
  String get settingsStartupSection;

  /// No description provided for @settingsStartPage.
  ///
  /// In en, this message translates to:
  /// **'Open at launch'**
  String get settingsStartPage;

  /// No description provided for @settingsStartPageHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get settingsStartPageHome;

  /// No description provided for @settingsStartPageLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get settingsStartPageLibrary;

  /// No description provided for @settingsStartPageLast.
  ///
  /// In en, this message translates to:
  /// **'Last page'**
  String get settingsStartPageLast;

  /// No description provided for @settingsDefaultRepeat.
  ///
  /// In en, this message translates to:
  /// **'Default repeat mode'**
  String get settingsDefaultRepeat;

  /// No description provided for @settingsDefaultRepeatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Repeat mode applied by default when switching playlists or albums'**
  String get settingsDefaultRepeatSubtitle;

  /// No description provided for @settingsRepeatOff.
  ///
  /// In en, this message translates to:
  /// **'No repeat'**
  String get settingsRepeatOff;

  /// No description provided for @settingsRepeatList.
  ///
  /// In en, this message translates to:
  /// **'Repeat list'**
  String get settingsRepeatList;

  /// No description provided for @settingsRepeatTrack.
  ///
  /// In en, this message translates to:
  /// **'Repeat track'**
  String get settingsRepeatTrack;

  /// No description provided for @settingsRememberWindow.
  ///
  /// In en, this message translates to:
  /// **'Remember window size and position'**
  String get settingsRememberWindow;

  /// No description provided for @settingsRememberWindowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restored at next launch; centred again if the screen it was on is gone'**
  String get settingsRememberWindowSubtitle;

  /// No description provided for @settingsSpotifyLinks.
  ///
  /// In en, this message translates to:
  /// **'Open Spotify links with Milad Music'**
  String get settingsSpotifyLinks;

  /// No description provided for @settingsSpotifyLinksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'spotify: links clicked in a browser or another app play in Milad Music'**
  String get settingsSpotifyLinksSubtitle;

  /// No description provided for @settingsSpotifyLinksOther.
  ///
  /// In en, this message translates to:
  /// **'Currently opened by {app}'**
  String settingsSpotifyLinksOther(Object app);

  /// No description provided for @settingsSpotifyLinksSystem.
  ///
  /// In en, this message translates to:
  /// **'Windows Default apps has another program chosen for spotify: links. Choose Milad Music there.'**
  String get settingsSpotifyLinksSystem;

  /// No description provided for @settingsConnectSection.
  ///
  /// In en, this message translates to:
  /// **'Spotify Connect'**
  String get settingsConnectSection;

  /// No description provided for @settingsConnectEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable Spotify Connect'**
  String get settingsConnectEnabled;

  /// No description provided for @settingsConnectEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show and control playback on your other devices'**
  String get settingsConnectEnabledSubtitle;

  /// No description provided for @settingsConnectDeviceName.
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get settingsConnectDeviceName;

  /// No description provided for @settingsConnectDeviceNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How Milad Music appears in your other devices\' device list. Leave empty for the default'**
  String get settingsConnectDeviceNameSubtitle;

  /// No description provided for @settingsConnectUseDeviceName.
  ///
  /// In en, this message translates to:
  /// **'Use device name'**
  String get settingsConnectUseDeviceName;

  /// No description provided for @settingsConnectReportOnLaunch.
  ///
  /// In en, this message translates to:
  /// **'Sync playback on launch'**
  String get settingsConnectReportOnLaunch;

  /// No description provided for @settingsConnectReportOnLaunchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show Milad Music\'s current track on your other devices as soon as it opens, even before playing (takes over an idle session)'**
  String get settingsConnectReportOnLaunchSubtitle;

  /// No description provided for @settingsRemoteLyricsLead.
  ///
  /// In en, this message translates to:
  /// **'Remote lyrics lead'**
  String get settingsRemoteLyricsLead;

  /// No description provided for @settingsRemoteLyricsLeadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When another device is playing: raise it if lyrics lag behind the singing, lower it if they run ahead'**
  String get settingsRemoteLyricsLeadSubtitle;

  /// No description provided for @settingsNetworkSection.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get settingsNetworkSection;

  /// No description provided for @settingsProxy.
  ///
  /// In en, this message translates to:
  /// **'Proxy'**
  String get settingsProxy;

  /// No description provided for @settingsProxySystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsProxySystem;

  /// No description provided for @settingsProxyNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get settingsProxyNone;

  /// No description provided for @settingsProxyManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get settingsProxyManual;

  /// No description provided for @settingsProxySystemDetected.
  ///
  /// In en, this message translates to:
  /// **'System proxy: {endpoint}'**
  String settingsProxySystemDetected(Object endpoint);

  /// No description provided for @settingsProxySystemEmpty.
  ///
  /// In en, this message translates to:
  /// **'No system proxy set — connecting directly'**
  String get settingsProxySystemEmpty;

  /// No description provided for @settingsProxySystemAuto.
  ///
  /// In en, this message translates to:
  /// **'System uses an automatic proxy configuration (PAC / auto-detect)'**
  String get settingsProxySystemAuto;

  /// No description provided for @settingsProxyNoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All requests connect directly, without a proxy'**
  String get settingsProxyNoneSubtitle;

  /// No description provided for @settingsProxyManualSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the address and port of an HTTP proxy'**
  String get settingsProxyManualSubtitle;

  /// No description provided for @settingsProxyServer.
  ///
  /// In en, this message translates to:
  /// **'Proxy server'**
  String get settingsProxyServer;

  /// No description provided for @settingsProxyHostHint.
  ///
  /// In en, this message translates to:
  /// **'127.0.0.1'**
  String get settingsProxyHostHint;

  /// No description provided for @settingsProxyPortHint.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get settingsProxyPortHint;

  /// No description provided for @settingsProxyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid address and a port between 1 and 65535'**
  String get settingsProxyInvalid;

  /// No description provided for @settingsProxyAuth.
  ///
  /// In en, this message translates to:
  /// **'Proxy authentication (optional)'**
  String get settingsProxyAuth;

  /// No description provided for @settingsProxyUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get settingsProxyUsernameHint;

  /// No description provided for @settingsProxyPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settingsProxyPasswordHint;

  /// No description provided for @settingsProxyUsernameInvalid.
  ///
  /// In en, this message translates to:
  /// **'The username can\'t contain a colon (:). It separates the username from the password, so the proxy would reject the credentials'**
  String get settingsProxyUsernameInvalid;

  /// No description provided for @settingsProxyAuthIncomplete.
  ///
  /// In en, this message translates to:
  /// **'HTTPS can use one-sided credentials; HTTP proxy authentication requires both fields'**
  String get settingsProxyAuthIncomplete;

  /// No description provided for @settingsProxyTest.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get settingsProxyTest;

  /// No description provided for @settingsProxyTesting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to Spotify…'**
  String get settingsProxyTesting;

  /// No description provided for @settingsProxyTestOk.
  ///
  /// In en, this message translates to:
  /// **'Connected in {ms} ms'**
  String settingsProxyTestOk(Object ms);

  /// No description provided for @settingsProxyTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed: {error}'**
  String settingsProxyTestFailed(Object error);

  /// No description provided for @settingsProxyFootnote.
  ///
  /// In en, this message translates to:
  /// **'Only HTTP proxies are supported (the mixed port of Clash or v2rayN works). A manual proxy may use a username and password, e.g. a self-hosted relay. The login page always follows the system proxy.'**
  String get settingsProxyFootnote;

  /// No description provided for @settingsPrivacySection.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacySection;

  /// No description provided for @settingsClearSearchHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear search history'**
  String get settingsClearSearchHistory;

  /// No description provided for @settingsSearchHistoryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 search} other{{count} searches}}'**
  String settingsSearchHistoryCount(num count);

  /// No description provided for @settingsSearchHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No search history'**
  String get settingsSearchHistoryEmpty;

  /// No description provided for @settingsClearLyricsCache.
  ///
  /// In en, this message translates to:
  /// **'Clear lyrics cache'**
  String get settingsClearLyricsCache;

  /// No description provided for @settingsClearLyricsCacheSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lyrics will be fetched from Spotify again'**
  String get settingsClearLyricsCacheSubtitle;

  /// No description provided for @settingsCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get settingsCleared;

  /// No description provided for @settingsAboutSection.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAboutSection;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @shortcutEditHint.
  ///
  /// In en, this message translates to:
  /// **'Click a shortcut to change it and press the new keys. Esc cancels, Backspace clears.'**
  String get shortcutEditHint;

  /// No description provided for @shortcutPressKeys.
  ///
  /// In en, this message translates to:
  /// **'Press keys…'**
  String get shortcutPressKeys;

  /// No description provided for @shortcutNone.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get shortcutNone;

  /// No description provided for @shortcutNeedsModifier.
  ///
  /// In en, this message translates to:
  /// **'Must include Ctrl, Alt or Win, unless it is a function key (F1–F24).'**
  String get shortcutNeedsModifier;

  /// No description provided for @shortcutUnsupportedKey.
  ///
  /// In en, this message translates to:
  /// **'This key cannot be registered as a global shortcut. Try another one.'**
  String get shortcutUnsupportedKey;

  /// No description provided for @shortcutConflict.
  ///
  /// In en, this message translates to:
  /// **'Already used by \"{action}\".'**
  String shortcutConflict(Object action);

  /// No description provided for @shortcutGlobalSection.
  ///
  /// In en, this message translates to:
  /// **'Global shortcuts'**
  String get shortcutGlobalSection;

  /// No description provided for @shortcutGlobalHint.
  ///
  /// In en, this message translates to:
  /// **'Control playback while the window is in the background.'**
  String get shortcutGlobalHint;

  /// No description provided for @shortcutGlobalFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not register these global shortcuts, another app may be using them: {actions}'**
  String shortcutGlobalFailed(Object actions);

  /// No description provided for @shortcutResetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get shortcutResetAll;

  /// No description provided for @settingsCloseToTray.
  ///
  /// In en, this message translates to:
  /// **'Minimize to tray on close'**
  String get settingsCloseToTray;

  /// No description provided for @settingsCloseToTraySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep running in the system tray after closing the window, without stopping the music.'**
  String get settingsCloseToTraySubtitle;

  /// No description provided for @trayShow.
  ///
  /// In en, this message translates to:
  /// **'Show Milad Music'**
  String get trayShow;

  /// No description provided for @trayQuit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get trayQuit;

  /// No description provided for @settingsShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get settingsShortcuts;

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get settingsLicenses;

  /// No description provided for @shortcutPlayPause.
  ///
  /// In en, this message translates to:
  /// **'Play / pause'**
  String get shortcutPlayPause;

  /// No description provided for @shortcutNext.
  ///
  /// In en, this message translates to:
  /// **'Next song'**
  String get shortcutNext;

  /// No description provided for @shortcutPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous song'**
  String get shortcutPrevious;

  /// No description provided for @shortcutVolumeUp.
  ///
  /// In en, this message translates to:
  /// **'Volume up'**
  String get shortcutVolumeUp;

  /// No description provided for @shortcutVolumeDown.
  ///
  /// In en, this message translates to:
  /// **'Volume down'**
  String get shortcutVolumeDown;

  /// No description provided for @shortcutShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get shortcutShuffle;

  /// No description provided for @shortcutRepeat.
  ///
  /// In en, this message translates to:
  /// **'Change repeat mode'**
  String get shortcutRepeat;

  /// No description provided for @shortcutSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get shortcutSearch;

  /// No description provided for @shortcutBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get shortcutBack;

  /// No description provided for @shortcutForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get shortcutForward;

  /// No description provided for @shortcutImmersive.
  ///
  /// In en, this message translates to:
  /// **'Full-screen lyrics'**
  String get shortcutImmersive;

  /// No description provided for @shortcutImmersiveMode.
  ///
  /// In en, this message translates to:
  /// **'In full-screen lyrics: fill screen / window'**
  String get shortcutImmersiveMode;

  /// No description provided for @shortcutExitImmersive.
  ///
  /// In en, this message translates to:
  /// **'Exit full-screen lyrics'**
  String get shortcutExitImmersive;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Spotify account'**
  String get accountTitle;

  /// No description provided for @accountSignedOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Log in to sync your library'**
  String get accountSignedOutMessage;

  /// No description provided for @accountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get accountSignIn;

  /// No description provided for @accountSignOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get accountSignOut;

  /// No description provided for @accountSignOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get accountSignOutTitle;

  /// No description provided for @accountSignOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Your saved login and library cache will be removed from this device. You\'ll need to log in again.'**
  String get accountSignOutMessage;

  /// No description provided for @accountSignOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get accountSignOutConfirm;

  /// No description provided for @sleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get sleepTimer;

  /// No description provided for @sleepTimerMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String sleepTimerMinutes(num count);

  /// No description provided for @sleepTimerHour.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get sleepTimerHour;

  /// No description provided for @sleepTimerEndOfTrack.
  ///
  /// In en, this message translates to:
  /// **'End of track'**
  String get sleepTimerEndOfTrack;

  /// No description provided for @sleepTimerOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off timer'**
  String get sleepTimerOff;

  /// No description provided for @sleepTimerRemaining.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer: {time} left'**
  String sleepTimerRemaining(Object time);

  /// No description provided for @sleepTimerEndOfTrackActive.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer: pausing at end of track'**
  String get sleepTimerEndOfTrackActive;

  /// No description provided for @toastSleepTimerSet.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer set: {label}'**
  String toastSleepTimerSet(Object label);

  /// No description provided for @toastSleepTimerOff.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer turned off'**
  String get toastSleepTimerOff;

  /// No description provided for @shortcutOnHoveredTrack.
  ///
  /// In en, this message translates to:
  /// **'Hovered track: {action}'**
  String shortcutOnHoveredTrack(Object action);

  /// No description provided for @trackColumnTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get trackColumnTitle;

  /// No description provided for @trackColumnArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get trackColumnArtist;

  /// No description provided for @trackColumnAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get trackColumnAlbum;

  /// No description provided for @trackColumnAddedAt.
  ///
  /// In en, this message translates to:
  /// **'Date added'**
  String get trackColumnAddedAt;

  /// No description provided for @trackColumnDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get trackColumnDuration;

  /// No description provided for @trackSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get trackSortBy;

  /// No description provided for @trackSortCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom order'**
  String get trackSortCustom;

  /// No description provided for @trackViewAs.
  ///
  /// In en, this message translates to:
  /// **'View as'**
  String get trackViewAs;

  /// No description provided for @trackViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get trackViewList;

  /// No description provided for @trackViewCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get trackViewCompact;

  /// No description provided for @trackSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search in playlist'**
  String get trackSearchHint;

  /// No description provided for @trackSearchClose.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get trackSearchClose;

  /// No description provided for @trackSearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find \"{query}\"'**
  String trackSearchNoResults(Object query);

  /// No description provided for @addedToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get addedToday;

  /// No description provided for @addedDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String addedDaysAgo(num count);

  /// No description provided for @addedWeeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week ago} other{{count} weeks ago}}'**
  String addedWeeksAgo(num count);

  /// No description provided for @settingsGateway.
  ///
  /// In en, this message translates to:
  /// **'Spotify gateway'**
  String get settingsGateway;

  /// No description provided for @settingsGatewayDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect to Spotify APIs, media and Connect through your server. Browser login stays on Spotify. Applies to new connections after saving.'**
  String get settingsGatewayDescription;

  /// No description provided for @settingsGatewayUrl.
  ///
  /// In en, this message translates to:
  /// **'Gateway URL (including path)'**
  String get settingsGatewayUrl;

  /// No description provided for @settingsGatewayUser.
  ///
  /// In en, this message translates to:
  /// **'Gateway username'**
  String get settingsGatewayUser;

  /// No description provided for @settingsGatewayPassword.
  ///
  /// In en, this message translates to:
  /// **'Gateway password'**
  String get settingsGatewayPassword;

  /// No description provided for @settingsGatewayInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid HTTPS URL with one path segment, username and password.'**
  String get settingsGatewayInvalid;

  /// No description provided for @settingsApply.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get settingsApply;

  /// No description provided for @settingsCacheLocation.
  ///
  /// In en, this message translates to:
  /// **'Cache location'**
  String get settingsCacheLocation;

  /// No description provided for @settingsAudioCacheLocation.
  ///
  /// In en, this message translates to:
  /// **'Audio cache location'**
  String get settingsAudioCacheLocation;

  /// No description provided for @settingsArtworkCacheLocation.
  ///
  /// In en, this message translates to:
  /// **'Artwork cache location'**
  String get settingsArtworkCacheLocation;

  /// No description provided for @settingsLyricsCacheLocation.
  ///
  /// In en, this message translates to:
  /// **'Lyrics cache location'**
  String get settingsLyricsCacheLocation;

  /// No description provided for @settingsCacheAppData.
  ///
  /// In en, this message translates to:
  /// **'Application data (AppData)'**
  String get settingsCacheAppData;

  /// No description provided for @settingsCacheApplication.
  ///
  /// In en, this message translates to:
  /// **'Installation / portable app directory'**
  String get settingsCacheApplication;

  /// No description provided for @settingsCacheCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom directory'**
  String get settingsCacheCustom;

  /// No description provided for @settingsClearAllCache.
  ///
  /// In en, this message translates to:
  /// **'Clear all caches'**
  String get settingsClearAllCache;

  /// No description provided for @settingsClearAllCacheHelp.
  ///
  /// In en, this message translates to:
  /// **'Clear audio, artwork, lyrics and browser temporary caches. Your login, settings, library and playback history are kept, as is audio in use or downloading.'**
  String get settingsClearAllCacheHelp;

  /// No description provided for @settingsCacheLocationHelp.
  ///
  /// In en, this message translates to:
  /// **'Existing caches are moved and originals deleted after verification. Audio in use or downloading is moved when released. Custom locations use a Milad MusicCache folder inside the selected directory.'**
  String get settingsCacheLocationHelp;

  /// No description provided for @settingsCacheMigrated.
  ///
  /// In en, this message translates to:
  /// **'Moved {files} files; {deferred} in use; {failed} unsuccessful'**
  String settingsCacheMigrated(int files, int deferred, int failed);

  /// No description provided for @settingsCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Freed {size}; {deferred} in use; {failed} unsuccessful'**
  String settingsCacheCleared(String size, int deferred, int failed);

  /// No description provided for @settingsCacheLocationInvalid.
  ///
  /// In en, this message translates to:
  /// **'The directory is not writable or the path is invalid. Choose a local directory the app can access.'**
  String get settingsCacheLocationInvalid;

  /// No description provided for @settingsCacheLocationSaved.
  ///
  /// In en, this message translates to:
  /// **'Cache location updated'**
  String get settingsCacheLocationSaved;

  /// No description provided for @settingsCacheLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Absolute directory path'**
  String get settingsCacheLocationHint;

  /// No description provided for @settingsCacheChooseDirectory.
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get settingsCacheChooseDirectory;

  /// No description provided for @settingsCachePickerFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the folder picker. Try again or enter a path.'**
  String get settingsCachePickerFailed;

  /// No description provided for @settingsGatewayAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Switch gateway automatically'**
  String get settingsGatewayAutomatic;

  /// No description provided for @settingsGatewayAutomaticHelp.
  ///
  /// In en, this message translates to:
  /// **'Checks the exit country/region through Cloudflare on launch, network changes, resume and every 2 minutes, using your current proxy settings. If a check fails, the current route stays.'**
  String get settingsGatewayAutomaticHelp;

  /// No description provided for @settingsGatewayDirectCountries.
  ///
  /// In en, this message translates to:
  /// **'Countries/regions allowed to connect directly'**
  String get settingsGatewayDirectCountries;

  /// No description provided for @settingsGatewayDirectCountriesHelp.
  ///
  /// In en, this message translates to:
  /// **'Optional two-letter codes separated by commas or spaces. Empty: only CN uses the gateway and the rest connect directly. Filled: only listed countries/regions connect directly and the rest use the gateway.'**
  String get settingsGatewayDirectCountriesHelp;

  /// No description provided for @settingsGatewayCountriesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use two-letter country/region codes, for example US, JP, HK.'**
  String get settingsGatewayCountriesInvalid;

  /// No description provided for @settingsGatewayLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Country/region lookup failed; keeping the current route.'**
  String get settingsGatewayLookupFailed;

  /// No description provided for @settingsGatewayCountryPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the network\'s country/region; keeping the current route.'**
  String get settingsGatewayCountryPending;

  /// No description provided for @settingsGatewayCountryStatus.
  ///
  /// In en, this message translates to:
  /// **'Network country/region: {country} · {route}'**
  String settingsGatewayCountryStatus(String country, String route);

  /// No description provided for @settingsGatewayRouteProxy.
  ///
  /// In en, this message translates to:
  /// **'Gateway enabled'**
  String get settingsGatewayRouteProxy;

  /// No description provided for @settingsGatewayRouteDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct connection'**
  String get settingsGatewayRouteDirect;

  /// No description provided for @settingsGatewayRecheck.
  ///
  /// In en, this message translates to:
  /// **'Check country/region again'**
  String get settingsGatewayRecheck;

  /// No description provided for @lyricsTranslate.
  ///
  /// In en, this message translates to:
  /// **'Show translation'**
  String get lyricsTranslate;

  /// No description provided for @lyricsCancelTranslation.
  ///
  /// In en, this message translates to:
  /// **'Hide translation'**
  String get lyricsCancelTranslation;

  /// No description provided for @lyricsTranslationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not find translations. Tap to retry'**
  String get lyricsTranslationFailed;

  /// No description provided for @lyricsTranslating.
  ///
  /// In en, this message translates to:
  /// **'Finding translations · Tap to cancel'**
  String get lyricsTranslating;

  /// No description provided for @settingsLyricsAutoTranslate.
  ///
  /// In en, this message translates to:
  /// **'Translate lyrics automatically'**
  String get settingsLyricsAutoTranslate;

  /// No description provided for @settingsLyricsAutoTranslateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find existing translations by song title and artist: QQ Music, then NetEase, and finally LRCLIB when fallback is on. A more complete result is used only if it keeps every line already translated. Chinese script follows the interface.'**
  String get settingsLyricsAutoTranslateSubtitle;

  /// No description provided for @settingsLyricsExcludeInterface.
  ///
  /// In en, this message translates to:
  /// **'Skip the interface language'**
  String get settingsLyricsExcludeInterface;

  /// No description provided for @settingsLyricsExcluded.
  ///
  /// In en, this message translates to:
  /// **'Other languages to skip'**
  String get settingsLyricsExcluded;

  /// No description provided for @settingsLyricsExcludedHint.
  ///
  /// In en, this message translates to:
  /// **'Comma-separated: en, ja, zh-Hans (Simplified), zh-Hant (Traditional); zh excludes both. Leave empty to clear.'**
  String get settingsLyricsExcludedHint;

  /// No description provided for @settingsLyricsExcludedInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter language codes, e.g. en, ja, zh-Hans, zh-Hant'**
  String get settingsLyricsExcludedInvalid;

  /// No description provided for @settingsCanvas.
  ///
  /// In en, this message translates to:
  /// **'Spotify Canvas'**
  String get settingsCanvas;

  /// No description provided for @settingsCanvasSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show official looping artwork during playback. Use still artwork when unavailable or when reduced motion is enabled.'**
  String get settingsCanvasSubtitle;

  /// No description provided for @settingsAppleMusicArtist.
  ///
  /// In en, this message translates to:
  /// **'Apple Music artist videos'**
  String get settingsAppleMusicArtist;

  /// No description provided for @settingsAppleMusicArtistSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play Apple Music artist videos when available; otherwise keep the original Spotify artist photo. Sends the artist name to Apple.'**
  String get settingsAppleMusicArtistSubtitle;

  /// No description provided for @lyricsTranslationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No translation in this language'**
  String get lyricsTranslationUnavailable;

  /// No description provided for @settingsLanguageJa.
  ///
  /// In en, this message translates to:
  /// **'日本語'**
  String get settingsLanguageJa;

  /// No description provided for @homeRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh home'**
  String get homeRefresh;

  /// No description provided for @homeRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh. Check your connection and try again.'**
  String get homeRefreshFailed;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to Spotify'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in once on Spotify’s official page.\nThe remaining authorization steps finish automatically.'**
  String get loginSubtitle;

  /// No description provided for @loginTermsNotice.
  ///
  /// In en, this message translates to:
  /// **'Logging in as an official client does not comply with Spotify’s terms of service. Consider using a secondary account.'**
  String get loginTermsNotice;

  /// No description provided for @loginPasswordPrivate.
  ///
  /// In en, this message translates to:
  /// **'Milad Music does not access your password'**
  String get loginPasswordPrivate;

  /// No description provided for @loginOfficialPage.
  ///
  /// In en, this message translates to:
  /// **'Log in using Spotify’s official page'**
  String get loginOfficialPage;

  /// No description provided for @loginRemoteDevices.
  ///
  /// In en, this message translates to:
  /// **'Control your other Spotify devices after logging in'**
  String get loginRemoteDevices;

  /// No description provided for @loginSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Logged in as {name}'**
  String loginSignedInAs(String name);

  /// No description provided for @loginPlaybackReady.
  ///
  /// In en, this message translates to:
  /// **'Full-track playback is ready'**
  String get loginPlaybackReady;

  /// No description provided for @loginBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get loginBack;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @webLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Full-track playback: Web login'**
  String get webLoginTitle;

  /// No description provided for @webLoginCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Full-track playback (Web login)'**
  String get webLoginCardTitle;

  /// No description provided for @webLoginReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to play full tracks'**
  String get webLoginReady;

  /// No description provided for @webLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Log in once to enable full-track playback'**
  String get webLoginRequired;

  /// No description provided for @webLoginConsentHint.
  ///
  /// In en, this message translates to:
  /// **'If the page asks for confirmation, select Agree to finish authorization. The other steps have completed automatically.'**
  String get webLoginConsentHint;

  /// No description provided for @webLoginPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing playback credentials…'**
  String get webLoginPreparing;

  /// No description provided for @webLoginAuthorizing.
  ///
  /// In en, this message translates to:
  /// **'Completing account authorization…'**
  String get webLoginAuthorizing;

  /// No description provided for @webLoginFinishing.
  ///
  /// In en, this message translates to:
  /// **'Finishing login…'**
  String get webLoginFinishing;

  /// No description provided for @webLoginBackgroundHint.
  ///
  /// In en, this message translates to:
  /// **'You are logged in. The remaining steps will finish automatically.'**
  String get webLoginBackgroundHint;

  /// No description provided for @webLoginSocialHint.
  ///
  /// In en, this message translates to:
  /// **'Registered with Google or Apple? Log in here with your email and password. If you have no password, set one with “Forgot password” on Spotify’s website.'**
  String get webLoginSocialHint;

  /// No description provided for @webLoginOldWebViewHint.
  ///
  /// In en, this message translates to:
  /// **'The system WebView is old (Chrome {version}), so login pages from Apple and other providers may not work. Set a Spotify password in your browser first (if you hid your email with Apple, use the address Apple created), then log in here with your email and password. Or update “Android System WebView” in your app store and try again.'**
  String webLoginOldWebViewHint(Object version);

  /// No description provided for @webLoginSetPassword.
  ///
  /// In en, this message translates to:
  /// **'Set password'**
  String get webLoginSetPassword;

  /// No description provided for @manualLoginEntry.
  ///
  /// In en, this message translates to:
  /// **'Manual login'**
  String get manualLoginEntry;

  /// No description provided for @manualLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Manual login'**
  String get manualLoginTitle;

  /// No description provided for @manualLoginIntro.
  ///
  /// In en, this message translates to:
  /// **'If the login page won\'t load or gets stuck (for example, a car head unit with an outdated WebView), log in to open.spotify.com in a browser that works, then copy the cookie named sp_dc here. A browser on a computer or a phone both work.'**
  String get manualLoginIntro;

  /// No description provided for @manualLoginSteps.
  ///
  /// In en, this message translates to:
  /// **'Chrome / Edge on a computer: after signing in to open.spotify.com, press F12, open Application → Cookies → https://open.spotify.com, find sp_dc and copy its value. You can also paste the whole cookie string and sp_dc will be picked out.'**
  String get manualLoginSteps;

  /// No description provided for @manualLoginWarning.
  ///
  /// In en, this message translates to:
  /// **'sp_dc is your signed-in session. Paste it only here and never send it to anyone. Signing out in that browser may invalidate it.'**
  String get manualLoginWarning;

  /// No description provided for @manualLoginSpDcLabel.
  ///
  /// In en, this message translates to:
  /// **'sp_dc'**
  String get manualLoginSpDcLabel;

  /// No description provided for @manualLoginSpDcHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the sp_dc value or the whole cookie string'**
  String get manualLoginSpDcHint;

  /// No description provided for @manualLoginUaLabel.
  ///
  /// In en, this message translates to:
  /// **'User-Agent (optional)'**
  String get manualLoginUaLabel;

  /// No description provided for @manualLoginUaHint.
  ///
  /// In en, this message translates to:
  /// **'Run navigator.userAgent in that browser\'s console and copy the result; leave empty to use the built-in one'**
  String get manualLoginUaHint;

  /// No description provided for @manualLoginSubmit.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get manualLoginSubmit;

  /// No description provided for @manualLoginInvalidSpDc.
  ///
  /// In en, this message translates to:
  /// **'No valid sp_dc found. Please check what you pasted.'**
  String get manualLoginInvalidSpDc;

  /// No description provided for @manualLoginInvalidUa.
  ///
  /// In en, this message translates to:
  /// **'The User-Agent must be a single line of ASCII text'**
  String get manualLoginInvalidUa;

  /// No description provided for @manualLoginRejected.
  ///
  /// In en, this message translates to:
  /// **'Spotify rejected this sp_dc. It may have expired or been signed out; please copy it again from the browser.'**
  String get manualLoginRejected;

  /// No description provided for @manualLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login didn\'t finish: {detail}'**
  String manualLoginFailed(Object detail);

  /// No description provided for @webLoginPopupTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get webLoginPopupTitle;

  /// No description provided for @loginBrowserFallback.
  ///
  /// In en, this message translates to:
  /// **'Could not open the browser. The login link was copied; paste it into your browser.'**
  String get loginBrowserFallback;

  /// No description provided for @loginBrowserTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish logging in with your browser'**
  String get loginBrowserTitle;

  /// No description provided for @loginBrowserSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This page will continue automatically after you log in and approve access.'**
  String get loginBrowserSubtitle;

  /// No description provided for @loginReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get loginReopen;

  /// No description provided for @loginLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Login link copied'**
  String get loginLinkCopied;

  /// No description provided for @loginCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get loginCopyLink;

  /// No description provided for @updatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Software updates'**
  String get updatesTitle;

  /// No description provided for @updatesChannel.
  ///
  /// In en, this message translates to:
  /// **'Update channel'**
  String get updatesChannel;

  /// No description provided for @updatesChannelHint.
  ///
  /// In en, this message translates to:
  /// **'You only ever move to a higher build number. Switching channels never downgrades.'**
  String get updatesChannelHint;

  /// No description provided for @updatesChannelRelease.
  ///
  /// In en, this message translates to:
  /// **'Release (stable)'**
  String get updatesChannelRelease;

  /// No description provided for @updatesChannelBeta.
  ///
  /// In en, this message translates to:
  /// **'Beta'**
  String get updatesChannelBeta;

  /// No description provided for @updatesChannelSelfTest.
  ///
  /// In en, this message translates to:
  /// **'Self-test (developers only)'**
  String get updatesChannelSelfTest;

  /// No description provided for @updatesSelfTestWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch to self-test builds?'**
  String get updatesSelfTestWarningTitle;

  /// No description provided for @updatesSelfTestWarning.
  ///
  /// In en, this message translates to:
  /// **'Self-test builds are generated automatically for every commit and are completely unverified. They may fail to start, lose data or corrupt settings, so don\'t use them day to day. Versions only move forward: after installing one, you can\'t return to a release until a release with a higher build number is published.'**
  String get updatesSelfTestWarning;

  /// No description provided for @updatesSelfTestConfirm.
  ///
  /// In en, this message translates to:
  /// **'I am a developer, switch anyway'**
  String get updatesSelfTestConfirm;

  /// No description provided for @updatesBuild.
  ///
  /// In en, this message translates to:
  /// **'build {build}'**
  String updatesBuild(Object build);

  /// No description provided for @updatesMode.
  ///
  /// In en, this message translates to:
  /// **'Update preference'**
  String get updatesMode;

  /// No description provided for @updatesManual.
  ///
  /// In en, this message translates to:
  /// **'Manual update'**
  String get updatesManual;

  /// No description provided for @updatesAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Download automatically'**
  String get updatesAutomatic;

  /// No description provided for @updatesDisabled.
  ///
  /// In en, this message translates to:
  /// **'Do not check'**
  String get updatesDisabled;

  /// No description provided for @updatesHint.
  ///
  /// In en, this message translates to:
  /// **'Check for new versions automatically. Automatic mode downloads in the background and waits for your confirmation to install, without interrupting playback.'**
  String get updatesHint;

  /// No description provided for @updatesCheck.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updatesCheck;

  /// No description provided for @updatesChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates…'**
  String get updatesChecking;

  /// No description provided for @updatesCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current version'**
  String get updatesCurrent;

  /// No description provided for @updatesUpToDate.
  ///
  /// In en, this message translates to:
  /// **'You are up to date'**
  String get updatesUpToDate;

  /// No description provided for @updatesAvailable.
  ///
  /// In en, this message translates to:
  /// **'New version available'**
  String get updatesAvailable;

  /// No description provided for @updatesNotes.
  ///
  /// In en, this message translates to:
  /// **'Release notes'**
  String get updatesNotes;

  /// No description provided for @updatesNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No release notes were provided.'**
  String get updatesNoNotes;

  /// No description provided for @updatesDownload.
  ///
  /// In en, this message translates to:
  /// **'Download update'**
  String get updatesDownload;

  /// No description provided for @updatesDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading and verifying…'**
  String get updatesDownloading;

  /// No description provided for @updatesReady.
  ///
  /// In en, this message translates to:
  /// **'Update ready'**
  String get updatesReady;

  /// No description provided for @updatesReadyHint.
  ///
  /// In en, this message translates to:
  /// **'The update has been downloaded and verified. Installing closes the app; you can also continue later in Settings.'**
  String get updatesReadyHint;

  /// No description provided for @updatesAndroidHint.
  ///
  /// In en, this message translates to:
  /// **'The APK has been downloaded and verified. Confirm to open the system installer.'**
  String get updatesAndroidHint;

  /// No description provided for @updatesInstall.
  ///
  /// In en, this message translates to:
  /// **'Restart and install'**
  String get updatesInstall;

  /// No description provided for @updatesInstallApk.
  ///
  /// In en, this message translates to:
  /// **'Install APK'**
  String get updatesInstallApk;

  /// No description provided for @updatesInstalling.
  ///
  /// In en, this message translates to:
  /// **'Preparing installation…'**
  String get updatesInstalling;

  /// No description provided for @updatesSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip this version'**
  String get updatesSkip;

  /// No description provided for @updatesLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updatesLater;

  /// No description provided for @updatesPage.
  ///
  /// In en, this message translates to:
  /// **'Manual update · Release page'**
  String get updatesPage;

  /// No description provided for @updatesFailed.
  ///
  /// In en, this message translates to:
  /// **'Update failed. Retry or visit the release page.'**
  String get updatesFailed;

  /// No description provided for @updatesPermission.
  ///
  /// In en, this message translates to:
  /// **'Allow Milad Music to install unknown apps, then return and tap “Install APK” again.'**
  String get updatesPermission;

  /// No description provided for @updatesUnsupported.
  ///
  /// In en, this message translates to:
  /// **'In-app installation is unavailable on this platform. Use the release page to update manually.'**
  String get updatesUnsupported;

  /// No description provided for @updatesDetails.
  ///
  /// In en, this message translates to:
  /// **'View update'**
  String get updatesDetails;

  /// No description provided for @webLoginRegionChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking network region…'**
  String get webLoginRegionChecking;

  /// No description provided for @webLoginRegionCheckingHint.
  ///
  /// In en, this message translates to:
  /// **'Confirming where your network exits before the login page loads, so login doesn\'t fail in an unsupported region.'**
  String get webLoginRegionCheckingHint;

  /// No description provided for @webLoginRegionBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your network exits in mainland China'**
  String get webLoginRegionBlockedTitle;

  /// No description provided for @webLoginRegionBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'Spotify isn\'t available in mainland China, so logging in will likely fail or be restricted. Turn on a proxy, switch to an overseas node, then check again.'**
  String get webLoginRegionBlockedBody;

  /// No description provided for @webLoginRegionRecheck.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get webLoginRegionRecheck;

  /// No description provided for @webLoginRegionForceSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip anyway'**
  String get webLoginRegionForceSkip;

  /// No description provided for @webLoginRegionSkipThisRun.
  ///
  /// In en, this message translates to:
  /// **'Skip checks until next launch'**
  String get webLoginRegionSkipThisRun;

  /// No description provided for @settingsAnimDebugSection.
  ///
  /// In en, this message translates to:
  /// **'Animation debugging (temporary)'**
  String get settingsAnimDebugSection;

  /// No description provided for @settingsAnimDebugFooter.
  ///
  /// In en, this message translates to:
  /// **'Applies to this run only and resets on restart. Use it to find what drops frames: turn items off one by one and see which makes it smooth.'**
  String get settingsAnimDebugFooter;

  /// No description provided for @settingsAnimDebugResetAll.
  ///
  /// In en, this message translates to:
  /// **'Restore all'**
  String get settingsAnimDebugResetAll;

  /// No description provided for @settingsAnimDebugAllMotion.
  ///
  /// In en, this message translates to:
  /// **'Turn off all transition animations'**
  String get settingsAnimDebugAllMotion;

  /// No description provided for @settingsAnimDebugAllMotionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Same as the system “remove animations”: UI transitions and the flowing background stop'**
  String get settingsAnimDebugAllMotionSubtitle;

  /// No description provided for @settingsAnimDebugLyricsLine.
  ///
  /// In en, this message translates to:
  /// **'Turn off lyric line focus animation'**
  String get settingsAnimDebugLyricsLine;

  /// No description provided for @settingsAnimDebugLyricsLineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scale, blur and opacity changes switch instantly instead of easing'**
  String get settingsAnimDebugLyricsLineSubtitle;

  /// No description provided for @settingsAnimDebugLyricsScroll.
  ///
  /// In en, this message translates to:
  /// **'Turn off lyric line-change scrolling'**
  String get settingsAnimDebugLyricsScroll;

  /// No description provided for @settingsAnimDebugLyricsScrollSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The list jumps straight to position when the line changes, with no movement transition'**
  String get settingsAnimDebugLyricsScrollSubtitle;

  /// No description provided for @settingsAnimDebugLyricsMask.
  ///
  /// In en, this message translates to:
  /// **'Turn off lyric edge fade mask'**
  String get settingsAnimDebugLyricsMask;

  /// No description provided for @settingsAnimDebugLyricsMaskSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Removes the full-area offscreen mask used to fade the top and bottom edges'**
  String get settingsAnimDebugLyricsMaskSubtitle;

  /// No description provided for @settingsAnimDebugGlass.
  ///
  /// In en, this message translates to:
  /// **'Turn off glass background blur'**
  String get settingsAnimDebugGlass;

  /// No description provided for @settingsAnimDebugGlassSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Glass cards and buttons stop blurring what\'s behind them every frame'**
  String get settingsAnimDebugGlassSubtitle;

  /// No description provided for @settingsAnimDebugBackground.
  ///
  /// In en, this message translates to:
  /// **'Turn off flowing background'**
  String get settingsAnimDebugBackground;

  /// No description provided for @settingsAnimDebugBackgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The lyrics background stays on a still frame'**
  String get settingsAnimDebugBackgroundSubtitle;

  /// No description provided for @settingsExternalLyricsSection.
  ///
  /// In en, this message translates to:
  /// **'Car & status bar lyrics'**
  String get settingsExternalLyricsSection;

  /// No description provided for @settingsBluetoothLyrics.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth lyrics'**
  String get settingsBluetoothLyrics;

  /// No description provided for @settingsBluetoothLyricsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'While a Bluetooth audio device is connected, the media title shows the current lyric line and artist/album show \"Song - Artist\", so car displays show lyrics line by line'**
  String get settingsBluetoothLyricsSubtitle;

  /// No description provided for @bluetoothLyricsOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get bluetoothLyricsOff;

  /// No description provided for @bluetoothLyricsCar.
  ///
  /// In en, this message translates to:
  /// **'Car devices'**
  String get bluetoothLyricsCar;

  /// No description provided for @bluetoothLyricsAll.
  ///
  /// In en, this message translates to:
  /// **'All devices'**
  String get bluetoothLyricsAll;

  /// No description provided for @settingsBluetoothLyricsTranslation.
  ///
  /// In en, this message translates to:
  /// **'Include translation'**
  String get settingsBluetoothLyricsTranslation;

  /// No description provided for @settingsBluetoothLyricsTranslationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When a translation exists, the title shows \"Original / Translation\"'**
  String get settingsBluetoothLyricsTranslationSubtitle;

  /// No description provided for @settingsBluetoothPermission.
  ///
  /// In en, this message translates to:
  /// **'Allow Bluetooth device detection'**
  String get settingsBluetoothPermission;

  /// No description provided for @settingsBluetoothPermissionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Detecting car devices needs the \"Nearby devices\" permission'**
  String get settingsBluetoothPermissionSubtitle;

  /// No description provided for @settingsBluetoothPermissionGrant.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get settingsBluetoothPermissionGrant;

  /// No description provided for @settingsBluetoothDevices.
  ///
  /// In en, this message translates to:
  /// **'Connected Bluetooth devices'**
  String get settingsBluetoothDevices;

  /// No description provided for @settingsBluetoothDevicesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No Bluetooth audio device connected'**
  String get settingsBluetoothDevicesEmpty;

  /// No description provided for @bluetoothDeviceUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed device'**
  String get bluetoothDeviceUnnamed;

  /// No description provided for @bluetoothDeviceCar.
  ///
  /// In en, this message translates to:
  /// **'Recognized as a car device; lyrics shown automatically'**
  String get bluetoothDeviceCar;

  /// No description provided for @bluetoothDeviceAll.
  ///
  /// In en, this message translates to:
  /// **'Lyrics shown automatically in all-devices mode'**
  String get bluetoothDeviceAll;

  /// No description provided for @bluetoothDeviceManual.
  ///
  /// In en, this message translates to:
  /// **'Also show lyrics on this device'**
  String get bluetoothDeviceManual;

  /// No description provided for @settingsFlymeLyrics.
  ///
  /// In en, this message translates to:
  /// **'Flyme status bar lyrics'**
  String get settingsFlymeLyrics;

  /// No description provided for @settingsFlymeLyricsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the current lyric line in the Meizu Flyme status bar while playing'**
  String get settingsFlymeLyricsSubtitle;

  /// No description provided for @audioOutputTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio output on this device'**
  String get audioOutputTitle;

  /// No description provided for @audioOutputSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get audioOutputSystemDefault;

  /// No description provided for @audioOutputSelected.
  ///
  /// In en, this message translates to:
  /// **'Playing here'**
  String get audioOutputSelected;

  /// No description provided for @audioOutputSystemSwitcher.
  ///
  /// In en, this message translates to:
  /// **'Choose output device'**
  String get audioOutputSystemSwitcher;

  /// No description provided for @audioOutputSystemSwitcherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open the system output panel: phone speaker, Bluetooth, wired headphones'**
  String get audioOutputSystemSwitcherSubtitle;

  /// No description provided for @audioOutputSystemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This system has no output switcher'**
  String get audioOutputSystemUnavailable;

  /// No description provided for @audioOutputWebViewNote.
  ///
  /// In en, this message translates to:
  /// **'Playing through the browser engine; switching is not supported yet, using the system default'**
  String get audioOutputWebViewNote;

  /// No description provided for @playbackEngineCurrent.
  ///
  /// In en, this message translates to:
  /// **'Playback engine: {engine}'**
  String playbackEngineCurrent(Object engine);

  /// No description provided for @playbackEngineLocal.
  ///
  /// In en, this message translates to:
  /// **'Local player'**
  String get playbackEngineLocal;

  /// No description provided for @playbackEngineWebView.
  ///
  /// In en, this message translates to:
  /// **'WebView (browser engine)'**
  String get playbackEngineWebView;

  /// No description provided for @playbackEngineAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android native'**
  String get playbackEngineAndroid;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Playlist backup'**
  String get backupTitle;

  /// No description provided for @backupFooter.
  ///
  /// In en, this message translates to:
  /// **'Browse each account\'s liked songs and playlists, and import any selection into this account.'**
  String get backupFooter;

  /// No description provided for @backupUnsyncedTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync local playlists to Spotify'**
  String get backupUnsyncedTitle;

  /// No description provided for @backupUnsyncedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 playlist exists only on this device and is not in your account library yet} other{{count} playlists exist only on this device and are not in your account library yet}}'**
  String backupUnsyncedSubtitle(int count);

  /// No description provided for @backupEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable playlist backup'**
  String get backupEnable;

  /// No description provided for @backupEnableSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Back up this device\'s account automatically, or other accounts through a separate WebView'**
  String get backupEnableSubtitle;

  /// No description provided for @backupAutoCurrent.
  ///
  /// In en, this message translates to:
  /// **'Auto-back up this account'**
  String get backupAutoCurrent;

  /// No description provided for @backupAutoCurrentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save changes right away instead of waiting for the next scheduled backup'**
  String get backupAutoCurrentSubtitle;

  /// No description provided for @backupInterval.
  ///
  /// In en, this message translates to:
  /// **'Backup frequency'**
  String get backupInterval;

  /// No description provided for @backupIntervalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'At least 20 minutes, to avoid server rate limits'**
  String get backupIntervalSubtitle;

  /// No description provided for @backupIntervalMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String backupIntervalMinutes(int minutes);

  /// No description provided for @backupIntervalHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String backupIntervalHours(int hours);

  /// No description provided for @backupIntervalDays.
  ///
  /// In en, this message translates to:
  /// **'{days} d'**
  String backupIntervalDays(int days);

  /// No description provided for @backupAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add an account to sync'**
  String get backupAddAccount;

  /// No description provided for @backupAddAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to open.spotify.com in a separate WebView to read its saved playlists'**
  String get backupAddAccountSubtitle;

  /// No description provided for @backupSyncToAccount.
  ///
  /// In en, this message translates to:
  /// **'Sync backed-up playlists to this account'**
  String get backupSyncToAccount;

  /// No description provided for @backupSyncToAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Merge liked songs from the checked accounts into this one and sync their playlists'**
  String get backupSyncToAccountSubtitle;

  /// No description provided for @backupNow.
  ///
  /// In en, this message translates to:
  /// **'Back up all accounts now'**
  String get backupNow;

  /// No description provided for @backupNowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fetch the latest saved items from every account and store them locally'**
  String get backupNowSubtitle;

  /// No description provided for @backupAccountAdded.
  ///
  /// In en, this message translates to:
  /// **'Backed up \"{title}\" ({liked}, {playlists})'**
  String backupAccountAdded(String title, String liked, String playlists);

  /// No description provided for @backupAccountAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add the backup account: {error}'**
  String backupAccountAddFailed(String error);

  /// No description provided for @backupSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced {playlists} and merged {liked}'**
  String backupSynced(String playlists, String liked);

  /// No description provided for @backupImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing {playlists} in the background…'**
  String backupImporting(String playlists);

  /// No description provided for @backupImported.
  ///
  /// In en, this message translates to:
  /// **'Imported {playlists} and merged {liked}'**
  String backupImported(String playlists, String liked);

  /// No description provided for @backupSavedAll.
  ///
  /// In en, this message translates to:
  /// **'Saved playlists from all accounts'**
  String get backupSavedAll;

  /// No description provided for @backupSelectedHeader.
  ///
  /// In en, this message translates to:
  /// **'Saved playlists ({selected} of {total} selected)'**
  String backupSelectedHeader(int selected, int total);

  /// No description provided for @backupImportSelected.
  ///
  /// In en, this message translates to:
  /// **'Import selected ({count})'**
  String backupImportSelected(int count);

  /// No description provided for @backupBadgePrevious.
  ///
  /// In en, this message translates to:
  /// **'Previously logged in'**
  String get backupBadgePrevious;

  /// No description provided for @backupBadgeExternal.
  ///
  /// In en, this message translates to:
  /// **'External backup account'**
  String get backupBadgeExternal;

  /// No description provided for @backupAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'{title} ({badge})'**
  String backupAccountTitle(String title, String badge);

  /// No description provided for @backupAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{liked} · {playlists} saved'**
  String backupAccountSubtitle(String liked, String playlists);

  /// No description provided for @backupIncludeInSync.
  ///
  /// In en, this message translates to:
  /// **'Include in sync'**
  String get backupIncludeInSync;

  /// No description provided for @backupRemoveAccount.
  ///
  /// In en, this message translates to:
  /// **'Remove this backup account'**
  String get backupRemoveAccount;

  /// No description provided for @backupExitMultiSelect.
  ///
  /// In en, this message translates to:
  /// **'Exit multi-select'**
  String get backupExitMultiSelect;

  /// No description provided for @backupPickTracksImport.
  ///
  /// In en, this message translates to:
  /// **'Pick songs to import'**
  String get backupPickTracksImport;

  /// No description provided for @backupPickTracks.
  ///
  /// In en, this message translates to:
  /// **'Pick songs to save'**
  String get backupPickTracks;

  /// No description provided for @backupDialogImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick songs to import · {name}'**
  String backupDialogImportTitle(String name);

  /// No description provided for @backupDialogPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick songs to save · {name}'**
  String backupDialogPickTitle(String name);

  /// No description provided for @backupDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get backupDeselectAll;

  /// No description provided for @backupSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{selected} of {total} selected'**
  String backupSelectedCount(int selected, int total);

  /// No description provided for @backupImportedAsPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Imported {songs} as the playlist \"{name}\"'**
  String backupImportedAsPlaylist(String songs, String name);

  /// No description provided for @backupImportAsPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Import as playlist ({count})'**
  String backupImportAsPlaylist(int count);

  /// No description provided for @backupImportAsPlaylistShort.
  ///
  /// In en, this message translates to:
  /// **'Import as playlist'**
  String get backupImportAsPlaylistShort;

  /// No description provided for @backupLikedMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged {songs} into Liked Songs ({added} new)'**
  String backupLikedMerged(String songs, int added);

  /// No description provided for @backupLikedSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved {songs} ({added} new)'**
  String backupLikedSaved(String songs, int added);

  /// No description provided for @backupMergeLiked.
  ///
  /// In en, this message translates to:
  /// **'Merge into Liked Songs ({count})'**
  String backupMergeLiked(int count);

  /// No description provided for @backupMergeLikedShort.
  ///
  /// In en, this message translates to:
  /// **'Merge into Liked Songs'**
  String get backupMergeLikedShort;

  /// No description provided for @backupSaveSelected.
  ///
  /// In en, this message translates to:
  /// **'Save selected ({count})'**
  String backupSaveSelected(int count);

  /// No description provided for @backupLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to the Spotify account to back up'**
  String get backupLoginTitle;

  /// No description provided for @playlistSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync playlists to Spotify'**
  String get playlistSyncTitle;

  /// No description provided for @playlistSyncIntro.
  ///
  /// In en, this message translates to:
  /// **'In older versions, playlists you saved, created or imported from a backup stayed on this device, so the official app and web player could not see them. Selected playlists are written to your account: other people\'s playlists are added to your library, and your own are recreated under the same name.'**
  String get playlistSyncIntro;

  /// No description provided for @playlistSyncDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Done: 1 playlist synced to your account.} other{Done: {count} playlists synced to your account.}}'**
  String playlistSyncDone(int count);

  /// No description provided for @playlistSyncPartial.
  ///
  /// In en, this message translates to:
  /// **'Done: {done} synced, {failed} failed. You can retry the failed ones.'**
  String playlistSyncPartial(int done, int failed);

  /// No description provided for @playlistSyncAllDone.
  ///
  /// In en, this message translates to:
  /// **'All playlists are already synced to Spotify.'**
  String get playlistSyncAllDone;

  /// No description provided for @playlistSyncRunning.
  ///
  /// In en, this message translates to:
  /// **'Syncing — please keep this page open…'**
  String get playlistSyncRunning;

  /// No description provided for @playlistSyncSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String playlistSyncSelected(int count);

  /// No description provided for @playlistSyncStart.
  ///
  /// In en, this message translates to:
  /// **'Start sync'**
  String get playlistSyncStart;

  /// No description provided for @playlistSyncCreate.
  ///
  /// In en, this message translates to:
  /// **'Create in your account ({songs})'**
  String playlistSyncCreate(String songs);

  /// No description provided for @playlistSyncAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to library'**
  String get playlistSyncAdd;

  /// No description provided for @playlistSyncStateRunning.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get playlistSyncStateRunning;

  /// No description provided for @playlistSyncStateDone.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get playlistSyncStateDone;

  /// No description provided for @playlistSyncStateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed: {error}'**
  String playlistSyncStateFailed(String error);

  /// No description provided for @playlistSyncPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 playlist is not synced to Spotify} other{{count} playlists are not synced to Spotify}}'**
  String playlistSyncPromptTitle(int count);

  /// No description provided for @playlistSyncPromptBody.
  ///
  /// In en, this message translates to:
  /// **'In older versions, playlists you saved, created or imported from a backup stayed on this device, so the official app and web player could not see them. Saving and unsaving now sync to your account, and you can sync the leftover playlists now.\n\nYou can also find this later in Settings → Storage & backup → Playlist backup.'**
  String get playlistSyncPromptBody;

  /// No description provided for @playlistSyncPromptLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get playlistSyncPromptLater;

  /// No description provided for @playlistSyncPromptGo.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get playlistSyncPromptGo;

  /// No description provided for @playerCanvasPlay.
  ///
  /// In en, this message translates to:
  /// **'Play Canvas'**
  String get playerCanvasPlay;

  /// No description provided for @playerCanvasStop.
  ///
  /// In en, this message translates to:
  /// **'Stop Canvas'**
  String get playerCanvasStop;

  /// No description provided for @playlistCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 playlist} other{{count} playlists}}'**
  String playlistCount(int count);

  /// No description provided for @likedSongCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 liked song} other{{count} liked songs}}'**
  String likedSongCount(int count);

  /// No description provided for @authErrorSessionInvalidated.
  ///
  /// In en, this message translates to:
  /// **'Your login is no longer valid. Please log in again.'**
  String get authErrorSessionInvalidated;

  /// No description provided for @authErrorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your login has expired. Please log in again.'**
  String get authErrorSessionExpired;

  /// No description provided for @authErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach Spotify. Check your network or proxy.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed: {detail}'**
  String authErrorFailed(String detail);

  /// No description provided for @webLoginSaveSessionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the web session: {detail}'**
  String webLoginSaveSessionFailed(String detail);

  /// No description provided for @webLoginSessionRejected.
  ///
  /// In en, this message translates to:
  /// **'Spotify rejected this login (HTTP 401). Try again; if it keeps happening, your proxy or VPN exit is probably blocked.'**
  String get webLoginSessionRejected;

  /// No description provided for @webLoginTlsIntercepted.
  ///
  /// In en, this message translates to:
  /// **'TLS certificate verification failed, so Spotify can\'t be reached ({detail}). If a proxy or security software is intercepting HTTPS, give it a public certificate or turn it off.'**
  String webLoginTlsIntercepted(String detail);

  /// No description provided for @webLoginTokenPending.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the web token yet ({detail}). Retrying automatically.'**
  String webLoginTokenPending(String detail);

  /// No description provided for @webLoginPreparationFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear WebView cookies. Please try again.'**
  String get webLoginPreparationFailed;

  /// No description provided for @radioFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the song radio. Try again later.'**
  String get radioFailed;

  /// No description provided for @startupFailed.
  ///
  /// In en, this message translates to:
  /// **'Startup failed: {stage}'**
  String startupFailed(String stage);

  /// No description provided for @startupTimeout.
  ///
  /// In en, this message translates to:
  /// **'{stage} is taking too long. The app keeps trying and will open on its own when it finishes.'**
  String startupTimeout(String stage);

  /// No description provided for @startupCopyHint.
  ///
  /// In en, this message translates to:
  /// **'Copy the diagnostics and report them, then close and reopen the app.'**
  String get startupCopyHint;

  /// No description provided for @startupCopyDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Copy diagnostics'**
  String get startupCopyDiagnostics;

  /// No description provided for @startupRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get startupRestart;

  /// No description provided for @startupRestartHint.
  ///
  /// In en, this message translates to:
  /// **'Tap Restart to try again. If it still fails, copy the diagnostics and report them.'**
  String get startupRestartHint;

  /// No description provided for @hyperGlassPresetLarge.
  ///
  /// In en, this message translates to:
  /// **'Large card'**
  String get hyperGlassPresetLarge;

  /// No description provided for @hyperGlassPresetPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple tint'**
  String get hyperGlassPresetPurple;

  /// No description provided for @hyperGlassPresetBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue tint'**
  String get hyperGlassPresetBlue;

  /// No description provided for @hyperGlassPresetBionic.
  ///
  /// In en, this message translates to:
  /// **'Bionic glass'**
  String get hyperGlassPresetBionic;

  /// No description provided for @hyperGlassPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'{name} · Press and hold to feel the refraction highlight'**
  String hyperGlassPreviewHint(String name);

  /// No description provided for @libraryErrorNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not logged in, so nothing can be synced to your Spotify account.'**
  String get libraryErrorNotSignedIn;

  /// No description provided for @libraryErrorRead.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read your library: {detail}'**
  String libraryErrorRead(String detail);

  /// No description provided for @libraryErrorWrite.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {detail}'**
  String libraryErrorWrite(String detail);

  /// No description provided for @libraryErrorBadResponse.
  ///
  /// In en, this message translates to:
  /// **'Spotify returned unexpected data: {detail}'**
  String libraryErrorBadResponse(String detail);

  /// No description provided for @libraryErrorPartial.
  ///
  /// In en, this message translates to:
  /// **'The playlist was created, but adding its songs failed: {detail}'**
  String libraryErrorPartial(String detail);

  /// No description provided for @libraryErrorSaveToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Adding to your library failed: {detail}'**
  String libraryErrorSaveToLibrary(String detail);

  /// No description provided for @libraryErrorCreatePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Creating the playlist failed: {detail}'**
  String libraryErrorCreatePlaylist(String detail);

  /// No description provided for @libraryErrorAddNewToLibrary.
  ///
  /// In en, this message translates to:
  /// **'The playlist was created, but adding it to your library failed: {detail}'**
  String libraryErrorAddNewToLibrary(String detail);

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {detail}'**
  String backupFailed(String detail);

  /// No description provided for @backupAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t back up \"{title}\": {detail}'**
  String backupAccountFailed(String title, String detail);

  /// No description provided for @creditsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the credits. Please try again.'**
  String get creditsFailed;

  /// No description provided for @lyricsShowTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get lyricsShowTranslation;

  /// No description provided for @lyricsShowPronunciation.
  ///
  /// In en, this message translates to:
  /// **'Pronunciation'**
  String get lyricsShowPronunciation;

  /// No description provided for @lyricsOptions.
  ///
  /// In en, this message translates to:
  /// **'Lyrics Options'**
  String get lyricsOptions;

  /// No description provided for @lyricsSource.
  ///
  /// In en, this message translates to:
  /// **'Lyrics Source'**
  String get lyricsSource;

  /// No description provided for @lyricsSourceAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get lyricsSourceAuto;

  /// No description provided for @lyricsSourceAutoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Follows the priority in Settings'**
  String get lyricsSourceAutoSubtitle;

  /// No description provided for @lyricsSourceSyllable.
  ///
  /// In en, this message translates to:
  /// **'Word-synced'**
  String get lyricsSourceSyllable;

  /// No description provided for @lyricsSourceLine.
  ///
  /// In en, this message translates to:
  /// **'Line-synced'**
  String get lyricsSourceLine;

  /// No description provided for @lyricsSourceUnsynced.
  ///
  /// In en, this message translates to:
  /// **'Not synced'**
  String get lyricsSourceUnsynced;

  /// No description provided for @lyricsSourceNone.
  ///
  /// In en, this message translates to:
  /// **'No lyrics for this song'**
  String get lyricsSourceNone;

  /// No description provided for @lyricsSourceFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t check'**
  String get lyricsSourceFailed;

  /// No description provided for @lyricsSourceInUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get lyricsSourceInUse;

  /// No description provided for @lyricsRichFeatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Apple Music rich & progressive lyrics'**
  String get lyricsRichFeatureTitle;

  /// No description provided for @lyricsRichFeatureSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Opt in to progressive syllable sweep, spring lift, duet alignment, background vocals, and multi-source rich lyrics; turn off for classic lyrics'**
  String get lyricsRichFeatureSubtitle;

  /// No description provided for @lyricsKaraokeTitle.
  ///
  /// In en, this message translates to:
  /// **'Word-by-word karaoke & rich motion'**
  String get lyricsKaraokeTitle;

  /// No description provided for @lyricsKaraokeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable feathered syllable sweep, spring lift, duet alignment, and background vocals; turn off for line-by-line display'**
  String get lyricsKaraokeSubtitle;

  /// No description provided for @lyricsParticlesTitle.
  ///
  /// In en, this message translates to:
  /// **'Word-by-word particles'**
  String get lyricsParticlesTitle;

  /// No description provided for @lyricsParticlesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Particles form the letters where the song is right now. Only for word-by-word lyrics'**
  String get lyricsParticlesSubtitle;

  /// No description provided for @lyricsParticlesOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get lyricsParticlesOff;

  /// No description provided for @lyricsParticlesKind.
  ///
  /// In en, this message translates to:
  /// **'Kind of particle'**
  String get lyricsParticlesKind;

  /// No description provided for @lyricsParticlesSpecks.
  ///
  /// In en, this message translates to:
  /// **'Specks'**
  String get lyricsParticlesSpecks;

  /// No description provided for @lyricsParticlesSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get lyricsParticlesSnow;

  /// No description provided for @lyricsParticlesStars.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get lyricsParticlesStars;

  /// No description provided for @lyricsParticlesPetals.
  ///
  /// In en, this message translates to:
  /// **'Petals'**
  String get lyricsParticlesPetals;

  /// No description provided for @lyricsParticlesBubbles.
  ///
  /// In en, this message translates to:
  /// **'Bubbles'**
  String get lyricsParticlesBubbles;

  /// No description provided for @lyricsParticlesEmbers.
  ///
  /// In en, this message translates to:
  /// **'Sparks'**
  String get lyricsParticlesEmbers;

  /// No description provided for @lyricsParticlesSample.
  ///
  /// In en, this message translates to:
  /// **'Sing it'**
  String get lyricsParticlesSample;

  /// No description provided for @lyricsPreferRichTitle.
  ///
  /// In en, this message translates to:
  /// **'Prefer word-by-word rich lyrics'**
  String get lyricsPreferRichTitle;

  /// No description provided for @lyricsPreferRichSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When the first source only has line-synced lyrics, keep checking AMLL, QQ Music, NetEase, and LRCLIB for syllable timings and upgrade seamlessly'**
  String get lyricsPreferRichSubtitle;

  /// No description provided for @lyricsAutoPronunciationTitle.
  ///
  /// In en, this message translates to:
  /// **'Show pronunciation automatically'**
  String get lyricsAutoPronunciationTitle;

  /// No description provided for @lyricsAutoPronunciationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically display romaji or pinyin when available, and fetch missing pronunciation from QQ Music or NetEase'**
  String get lyricsAutoPronunciationSubtitle;

  /// No description provided for @lyricsAmllMirrorTitle.
  ///
  /// In en, this message translates to:
  /// **'AMLL TTML mirror URL'**
  String get lyricsAmllMirrorTitle;

  /// No description provided for @lyricsAmllMirrorHint.
  ///
  /// In en, this message translates to:
  /// **'Default: third-party mirror amll-ttml-db.stevexmh.net, falling back to GitHub'**
  String get lyricsAmllMirrorHint;

  /// No description provided for @lyricsAmllMirrorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When empty, track IDs are sent to the third-party mirror amll-ttml-db.stevexmh.net (listed in the AMLL repository README, easier to reach from mainland China), falling back to the GitHub repository if it fails; or enter another mirror prefix or a template URL with a trackId placeholder'**
  String get lyricsAmllMirrorSubtitle;

  /// No description provided for @lyricsAmllMirrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid http:// or https:// URL, or leave empty to reset to default'**
  String get lyricsAmllMirrorInvalid;

  /// No description provided for @lyricsAmllMirrorReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get lyricsAmllMirrorReset;

  /// No description provided for @settingsLyricsCacheTtl.
  ///
  /// In en, this message translates to:
  /// **'Smart lyrics cache retention'**
  String get settingsLyricsCacheTtl;

  /// No description provided for @settingsLyricsCacheTtlSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cache lyrics for every song by default; delete songs not played within this period'**
  String get settingsLyricsCacheTtlSubtitle;

  /// No description provided for @settingsLyricsCacheTtlSubtitleWithCount.
  ///
  /// In en, this message translates to:
  /// **'Cache lyrics per song and prune unplayed entries · {count} cached'**
  String settingsLyricsCacheTtlSubtitleWithCount(int count);

  /// No description provided for @settingsLyricsCacheTtlDays.
  ///
  /// In en, this message translates to:
  /// **'{days}d'**
  String settingsLyricsCacheTtlDays(int days);

  /// No description provided for @settingsLyricsCacheTtlNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get settingsLyricsCacheTtlNever;

  /// No description provided for @settingsClearLyricsCacheCount.
  ///
  /// In en, this message translates to:
  /// **'{count} cached songs — lyrics will be fetched again after clearing'**
  String settingsClearLyricsCacheCount(int count);

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// No description provided for @onboardingStepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardingStepLabel(Object current, Object total);

  /// No description provided for @onboardingAppearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a look you like'**
  String get onboardingAppearanceTitle;

  /// No description provided for @onboardingAppearanceBody.
  ///
  /// In en, this message translates to:
  /// **'You can change the theme, material and accent colour in Settings any time. Soft-light glass is a HyperOS-style frosted glass and is still in beta.'**
  String get onboardingAppearanceBody;

  /// No description provided for @onboardingConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Spotify Connect'**
  String get onboardingConnectTitle;

  /// No description provided for @onboardingConnectBody.
  ///
  /// In en, this message translates to:
  /// **'When it is on, your phones, computers and speakers on the same account can see Milad Music, hand playback over and control each other.'**
  String get onboardingConnectBody;

  /// No description provided for @onboardingConnectStatus.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get onboardingConnectStatus;

  /// No description provided for @onboardingConnectOnline.
  ///
  /// In en, this message translates to:
  /// **'Showing in the device list on your other devices'**
  String get onboardingConnectOnline;

  /// No description provided for @onboardingConnectPending.
  ///
  /// In en, this message translates to:
  /// **'Joining the device list, hang on a moment'**
  String get onboardingConnectPending;

  /// No description provided for @onboardingConnectOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach Spotify right now. It will retry once you\'re online'**
  String get onboardingConnectOffline;

  /// No description provided for @onboardingConnectSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Once you log in, this device shows up in the device list on your other devices'**
  String get onboardingConnectSignedOut;

  /// No description provided for @onboardingConnectOff.
  ///
  /// In en, this message translates to:
  /// **'Off. Your other devices can\'t see this one'**
  String get onboardingConnectOff;

  /// No description provided for @onboardingPlaybackTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get onboardingPlaybackTitle;

  /// No description provided for @onboardingPlaybackBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the repeat mode Milad Music starts with, and whether similar songs keep playing when a list ends.'**
  String get onboardingPlaybackBody;

  /// No description provided for @onboardingLyricsTitle.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get onboardingLyricsTitle;

  /// No description provided for @onboardingLyricsBody.
  ///
  /// In en, this message translates to:
  /// **'Apple Music rich lyrics add word-by-word highlighting and duet layouts. They are off by default, and you can turn them on here. You can also pick the lyrics alignment, size and source order.'**
  String get onboardingLyricsBody;

  /// No description provided for @onboardingDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get onboardingDeviceTitle;

  /// No description provided for @onboardingDeviceBody.
  ///
  /// In en, this message translates to:
  /// **'These are only available on this device. Skip ahead if you don\'t need them.'**
  String get onboardingDeviceBody;

  /// No description provided for @onboardingDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set'**
  String get onboardingDoneTitle;

  /// No description provided for @onboardingDoneBody.
  ///
  /// In en, this message translates to:
  /// **'You can change any of this in Settings. To go through this guide again, open Settings, then Startup, then Getting started.'**
  String get onboardingDoneBody;

  /// No description provided for @settingsOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get settingsOnboarding;

  /// No description provided for @settingsOnboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Go through the first-run setup guide again'**
  String get settingsOnboardingSubtitle;

  /// No description provided for @superScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Super lyrics'**
  String get superScreenTitle;

  /// No description provided for @superScreenIntro.
  ///
  /// In en, this message translates to:
  /// **'Lyrics fill the whole screen. Full screen on a computer, landscape on a phone.'**
  String get superScreenIntro;

  /// No description provided for @superScreenOpen.
  ///
  /// In en, this message translates to:
  /// **'Open super lyrics'**
  String get superScreenOpen;

  /// No description provided for @superScreenExit.
  ///
  /// In en, this message translates to:
  /// **'Close super lyrics'**
  String get superScreenExit;

  /// No description provided for @superScreenKeepOthers.
  ///
  /// In en, this message translates to:
  /// **'Close here, keep the other displays'**
  String get superScreenKeepOthers;

  /// No description provided for @superScreenAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust'**
  String get superScreenAdjust;

  /// No description provided for @superScreenRotate.
  ///
  /// In en, this message translates to:
  /// **'Turn your phone sideways'**
  String get superScreenRotate;

  /// No description provided for @superScreenHelpExit.
  ///
  /// In en, this message translates to:
  /// **'Long-press, or press back twice, to leave'**
  String get superScreenHelpExit;

  /// No description provided for @superScreenHelpExitRear.
  ///
  /// In en, this message translates to:
  /// **'Long-press to leave'**
  String get superScreenHelpExitRear;

  /// No description provided for @superScreenHelpExitDesktop.
  ///
  /// In en, this message translates to:
  /// **'Press Esc, right-click or long-press to leave'**
  String get superScreenHelpExitDesktop;

  /// No description provided for @superScreenHelpPause.
  ///
  /// In en, this message translates to:
  /// **'Double-tap to pause'**
  String get superScreenHelpPause;

  /// No description provided for @superScreenHelpPauseKeys.
  ///
  /// In en, this message translates to:
  /// **'Double-click or {keys} to pause'**
  String superScreenHelpPauseKeys(Object keys);

  /// No description provided for @superScreenHelpSkip.
  ///
  /// In en, this message translates to:
  /// **'Swipe left for next, right for previous'**
  String get superScreenHelpSkip;

  /// No description provided for @superScreenHelpSkipKeys.
  ///
  /// In en, this message translates to:
  /// **'Swipe left for next, right for previous, or use {keys}'**
  String superScreenHelpSkipKeys(Object keys);

  /// No description provided for @superScreenHelpAgain.
  ///
  /// In en, this message translates to:
  /// **'Tap once to see this again in the corner'**
  String get superScreenHelpAgain;

  /// No description provided for @superScreenBackAgain.
  ///
  /// In en, this message translates to:
  /// **'Press back again to leave'**
  String get superScreenBackAgain;

  /// No description provided for @superScreenEnter.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get superScreenEnter;

  /// No description provided for @superScreenGuideSkip.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show this again'**
  String get superScreenGuideSkip;

  /// No description provided for @superScreenReveal.
  ///
  /// In en, this message translates to:
  /// **'Show words as they are sung'**
  String get superScreenReveal;

  /// No description provided for @superScreenRevealSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Words that have not been sung yet stay hidden, and so does the next line. Only for word-by-word lyrics'**
  String get superScreenRevealSubtitle;

  /// No description provided for @superScreenShowGuide.
  ///
  /// In en, this message translates to:
  /// **'Show the controls before opening'**
  String get superScreenShowGuide;

  /// No description provided for @superScreenOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Play something in Milad Music and the lyrics show up here'**
  String get superScreenOpenApp;

  /// No description provided for @superScreenMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get superScreenMinimal;

  /// No description provided for @superScreenMinimalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only the current line, everything below is hidden'**
  String get superScreenMinimalSubtitle;

  /// No description provided for @superScreenShowPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous line'**
  String get superScreenShowPrevious;

  /// No description provided for @superScreenShowNext.
  ///
  /// In en, this message translates to:
  /// **'Next line'**
  String get superScreenShowNext;

  /// No description provided for @superScreenShowTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get superScreenShowTranslation;

  /// No description provided for @superScreenShowTranslationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on “Community lyric translations” in the lyrics settings first'**
  String get superScreenShowTranslationSubtitle;

  /// No description provided for @superScreenShowCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get superScreenShowCover;

  /// No description provided for @superScreenShowTitle.
  ///
  /// In en, this message translates to:
  /// **'Title and artist'**
  String get superScreenShowTitle;

  /// No description provided for @superScreenShowProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress bar'**
  String get superScreenShowProgress;

  /// No description provided for @superScreenShowClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get superScreenShowClock;

  /// No description provided for @superScreenFontScale.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get superScreenFontScale;

  /// No description provided for @superScreenWeight.
  ///
  /// In en, this message translates to:
  /// **'Text weight'**
  String get superScreenWeight;

  /// No description provided for @superScreenWeightRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get superScreenWeightRegular;

  /// No description provided for @superScreenWeightBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get superScreenWeightBold;

  /// No description provided for @superScreenAlign.
  ///
  /// In en, this message translates to:
  /// **'Alignment'**
  String get superScreenAlign;

  /// No description provided for @superScreenAlignLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get superScreenAlignLeft;

  /// No description provided for @superScreenAlignCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get superScreenAlignCenter;

  /// No description provided for @superScreenAlignRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get superScreenAlignRight;

  /// No description provided for @superScreenTextColor.
  ///
  /// In en, this message translates to:
  /// **'Text color'**
  String get superScreenTextColor;

  /// No description provided for @superScreenTextColorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get superScreenTextColorWhite;

  /// No description provided for @superScreenTextColorCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get superScreenTextColorCover;

  /// No description provided for @superScreenTextColorAccent.
  ///
  /// In en, this message translates to:
  /// **'Accent'**
  String get superScreenTextColorAccent;

  /// No description provided for @superScreenBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get superScreenBackground;

  /// No description provided for @superScreenBackgroundFlow.
  ///
  /// In en, this message translates to:
  /// **'Flowing cover'**
  String get superScreenBackgroundFlow;

  /// No description provided for @superScreenBackgroundColor.
  ///
  /// In en, this message translates to:
  /// **'Cover color'**
  String get superScreenBackgroundColor;

  /// No description provided for @superScreenBackgroundBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get superScreenBackgroundBlack;

  /// No description provided for @superScreenDim.
  ///
  /// In en, this message translates to:
  /// **'Darken background'**
  String get superScreenDim;

  /// No description provided for @superScreenMargin.
  ///
  /// In en, this message translates to:
  /// **'Margin'**
  String get superScreenMargin;

  /// No description provided for @superScreenAnimation.
  ///
  /// In en, this message translates to:
  /// **'Line change'**
  String get superScreenAnimation;

  /// No description provided for @superScreenAnimationSlide.
  ///
  /// In en, this message translates to:
  /// **'Slide'**
  String get superScreenAnimationSlide;

  /// No description provided for @superScreenAnimationScale.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get superScreenAnimationScale;

  /// No description provided for @superScreenAnimationFade.
  ///
  /// In en, this message translates to:
  /// **'Fade'**
  String get superScreenAnimationFade;

  /// No description provided for @superScreenAnimationNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get superScreenAnimationNone;

  /// No description provided for @superScreenLead.
  ///
  /// In en, this message translates to:
  /// **'Lyrics timing'**
  String get superScreenLead;

  /// No description provided for @superScreenLeadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Positive is earlier, negative is later'**
  String get superScreenLeadSubtitle;

  /// No description provided for @superScreenDisplays.
  ///
  /// In en, this message translates to:
  /// **'Other displays'**
  String get superScreenDisplays;

  /// No description provided for @superScreenDisplaysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn one on to show the lyrics there too'**
  String get superScreenDisplaysSubtitle;

  /// No description provided for @superScreenNoDisplays.
  ///
  /// In en, this message translates to:
  /// **'No other display found'**
  String get superScreenNoDisplays;

  /// No description provided for @superScreenDisplayNumber.
  ///
  /// In en, this message translates to:
  /// **'Display {number}'**
  String superScreenDisplayNumber(Object number);

  /// No description provided for @superScreenDisplayRear.
  ///
  /// In en, this message translates to:
  /// **'Rear display'**
  String get superScreenDisplayRear;

  /// No description provided for @superScreenDisplayRefused.
  ///
  /// In en, this message translates to:
  /// **'The system didn\'t allow this display'**
  String get superScreenDisplayRefused;

  /// No description provided for @superScreenRearInset.
  ///
  /// In en, this message translates to:
  /// **'Rear display left margin'**
  String get superScreenRearInset;

  /// No description provided for @superScreenRearInsetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keeps clear of the cameras'**
  String get superScreenRearInsetSubtitle;

  /// No description provided for @superScreenRearNote.
  ///
  /// In en, this message translates to:
  /// **'Turn the rear display on before you lock the phone. If the system brings its clock back, opening Milad Music shows the lyrics again.'**
  String get superScreenRearNote;

  /// No description provided for @superScreenReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get superScreenReset;

  /// No description provided for @superScreenStop.
  ///
  /// In en, this message translates to:
  /// **'Close super lyrics'**
  String get superScreenStop;

  /// No description provided for @superScreenOnDisplay.
  ///
  /// In en, this message translates to:
  /// **'Super lyrics are on {name}'**
  String superScreenOnDisplay(Object name);

  /// No description provided for @superScreenNewDisplayTitle.
  ///
  /// In en, this message translates to:
  /// **'Start super lyrics on the new display?'**
  String get superScreenNewDisplayTitle;

  /// No description provided for @superScreenNewDisplayBody.
  ///
  /// In en, this message translates to:
  /// **'{name} was just connected. The lyrics fill that display, and this one stays free for other work.'**
  String superScreenNewDisplayBody(Object name);

  /// No description provided for @superScreenNewDisplayStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get superScreenNewDisplayStart;

  /// No description provided for @superScreenNewDisplayNever.
  ///
  /// In en, this message translates to:
  /// **'Don\'t ask again'**
  String get superScreenNewDisplayNever;

  /// No description provided for @superScreenAskNewDisplay.
  ///
  /// In en, this message translates to:
  /// **'Ask when a display is connected'**
  String get superScreenAskNewDisplay;

  /// No description provided for @superScreenAskNewDisplaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Offers to start super lyrics on that display'**
  String get superScreenAskNewDisplaySubtitle;

  /// No description provided for @superScreenDisplaysDesktop.
  ///
  /// In en, this message translates to:
  /// **'The lyrics show only on the displays that are on, now and the next time, and this one stays free for other work. Leave with Esc, a right click or a long press there, or with the TV button here. Turn the switch off to use this display again.'**
  String get superScreenDisplaysDesktop;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fa', 'ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
