// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String playbackRetryWaiting(int attempt, int total, int seconds) {
    return 'بدون اتصال سعی مجدد$attempt/$totalدر${seconds}s';
  }

  @override
  String playbackRetryRunning(int attempt, int total) {
    return 'در حال اتصال مجدد…سعی مجدد$attempt/$total';
  }

  @override
  String playbackRetryThrottled(int attempt, int total, int seconds) {
    return 'Spotify درخواست ها را محدود می کند. سعی مجدد$attempt/$totalدر${seconds}s';
  }

  @override
  String get appTitle => 'میلاد موزیک';

  @override
  String get shellBack => 'به عقب برگرد';

  @override
  String get shellForward => 'برو جلو';

  @override
  String get shellHome => 'صفحه اصلی';

  @override
  String get shellSearchShortcut => 'Ctrl K';

  @override
  String get shellAccountMenu => 'حساب';

  @override
  String get shellCollapseLibrary => 'کتابخانه خود را جمع کنید';

  @override
  String get shellExpandLibrary => 'کتابخانه خود را گسترش دهید';

  @override
  String get shellPlaybackStatus => 'وضعیت پخش';

  @override
  String get shellHidePanel => 'پنهان کردن';

  @override
  String get shellAboutArtist => 'درباره هنرمند';

  @override
  String shellMonthlyFollowers(Object count) {
    return 'دنبال کنندگان$count';
  }

  @override
  String get shellSignInTitle => 'برای دیدن کتابخانه خود وارد شوید';

  @override
  String get shellSignInMessage =>
      'لیست‌های پخش، آلبوم‌ها و هنرمندان ذخیره‌شده در اینجا نمایش داده می‌شوند.';

  @override
  String get shellSignIn => 'وارد شوید';

  @override
  String get windowMinimize => 'به حداقل رساندن';

  @override
  String get windowMaximize => 'به حداکثر رساندن';

  @override
  String get windowRestore => 'بازیابی کنید';

  @override
  String get windowClose => 'بستن';

  @override
  String get menuPlayback => 'پخش';

  @override
  String get menuNavigate => 'پیمایش کنید';

  @override
  String get menuEdit => 'ویرایش کنید';

  @override
  String get menuUndo => 'واگرد';

  @override
  String get menuRedo => 'دوباره انجام دهید';

  @override
  String get menuCut => 'برش دهید';

  @override
  String get menuCopy => 'کپی کنید';

  @override
  String get menuPaste => 'چسباندن';

  @override
  String get menuSelectAll => 'همه را انتخاب کنید';

  @override
  String get menuWindow => 'پنجره';

  @override
  String get menuSettings => 'تنظیمات…';

  @override
  String get commonCancel => 'لغو کنید';

  @override
  String get commonCreate => 'ایجاد کنید';

  @override
  String get commonDone => 'انجام شد';

  @override
  String get commonClose => 'بستن';

  @override
  String get commonClear => 'پاک کردن';

  @override
  String get commonRemove => 'حذف کنید';

  @override
  String get commonRetry => 'دوباره امتحان کنید';

  @override
  String get commonLoadMore => 'بیشتر بارگیری کنید';

  @override
  String get commonMoreOptions => 'گزینه های بیشتر';

  @override
  String get commonShowAll => 'نمایش همه';

  @override
  String get commonSeeMore => 'بیشتر ببینید';

  @override
  String get commonShowLess => 'کمتر نشان دادن';

  @override
  String get commonSettings => 'تنظیمات';

  @override
  String get commonShare => 'به اشتراک بگذارید';

  @override
  String subtitleJoin(Object first, Object second) {
    return '$first•$second';
  }

  @override
  String get navHome => 'صفحه اصلی';

  @override
  String get navSearch => 'جستجو کنید';

  @override
  String get navLibrary => 'کتابخانه شما';

  @override
  String get typeTrack => 'آهنگ';

  @override
  String get typeArtist => 'هنرمند';

  @override
  String get typePlaylist => 'لیست پخش';

  @override
  String get typePodcast => 'پادکست';

  @override
  String podcastEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسمت',
      one: '1 قسمت',
    );
    return '$_temp0';
  }

  @override
  String get podcastPlayed => 'بازی کرد';

  @override
  String podcastResumeFrom(String position) {
    return 'در$position';
  }

  @override
  String get podcastEmpty => 'هنوز قسمتی وجود ندارد';

  @override
  String get podcastLoadFailed =>
      'نمایش بارگیری نشد. اتصال خود را بررسی کنید و دوباره امتحان کنید';

  @override
  String get typeAlbum => 'آلبوم';

  @override
  String get typeSingle => 'مجرد';

  @override
  String get typeCompilation => 'تالیف';

  @override
  String get filterAll => 'همه';

  @override
  String get filterMusic => 'موسیقی';

  @override
  String get filterPodcasts => 'پادکست ها';

  @override
  String get filterSongs => 'آهنگ ها';

  @override
  String get filterArtists => 'هنرمندان';

  @override
  String get filterPlaylists => 'لیست های پخش';

  @override
  String get filterAlbums => 'آلبوم ها';

  @override
  String songCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آهنگ',
      one: '1 آهنگ',
    );
    return '$_temp0';
  }

  @override
  String songCountLoaded(Object count) {
    return '$countبارگیری شد';
  }

  @override
  String followerCount(Object count) {
    return 'دنبال کنندگان$count';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '${hours}hr$minutesدقیقه';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutesدقیقه$secondsثانیه';
  }

  @override
  String countAndDuration(Object count, Object duration) {
    return '$count،$duration';
  }

  @override
  String get greetingMorning => 'صبح بخیر';

  @override
  String get greetingAfternoon => 'ظهر بخیر';

  @override
  String get greetingEvening => 'عصر بخیر';

  @override
  String get likedSongs => 'آهنگ های دوست داشتنی';

  @override
  String get likedSongsDescription =>
      'تمام آهنگ های مورد علاقه شما در یک مکان.';

  @override
  String get playlistPlayingCachedCopy =>
      'این لیست پخش بازخوانی نشد. پخش کپی ذخیره شده';

  @override
  String get likeAdd => 'ذخیره در آهنگ های پسندیده';

  @override
  String get likeRemove => 'حذف از آهنگ های پسندیده';

  @override
  String get libraryAdd => 'در کتابخانه خود ذخیره کنید';

  @override
  String get libraryRemove => 'حذف از کتابخانه شما';

  @override
  String get homeLoadFailedTitle => 'توصیه ها بارگیری نشد';

  @override
  String get homeLoadFailedMessage =>
      'اتصال خود را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get authSessionExpiredTitle => 'جلسه شما به پایان رسیده است';

  @override
  String get authSessionExpiredMessage =>
      'Spotify به این ورود پایان داد (به عنوان مثال، شما از همه جا خارج شدید یا رمز عبور خود را تغییر دادید). لطفا دوباره وارد شوید.';

  @override
  String get authSignInAgain => 'دوباره وارد شوید';

  @override
  String get homeEmptyTitle => 'اینجا هنوز چیزی نیست';

  @override
  String get homeEmptyMessage =>
      'فیلتر دیگری را امتحان کنید یا بعداً دوباره بررسی کنید.';

  @override
  String get homeClearFilter => 'فیلتر را پاک کنید';

  @override
  String get homePodcastUnsupported => 'پادکست‌ها هنوز پشتیبانی نمی‌شوند';

  @override
  String get homeTypePodcast => 'پادکست';

  @override
  String get homeTypeEpisode => 'اپیزود';

  @override
  String get searchHint => 'به چی میخوای گوش بدی؟';

  @override
  String get searchRecent => 'جستجوهای اخیر';

  @override
  String get searchClearAll => 'پاک کردن همه';

  @override
  String get searchBrowseAll => 'همه را مرور کنید';

  @override
  String get watchFeedDiscoverTitle => 'چیز جدیدی کشف کنید';

  @override
  String get watchFeedBadge => 'کشف';

  @override
  String get watchFeedPaused => 'مکث کرد. برای از سرگیری ضربه بزنید';

  @override
  String get watchFeedMute => 'بی صدا';

  @override
  String get watchFeedUnmute => 'باصدا کردن';

  @override
  String watchFeedMonthlyListeners(String count) {
    return 'شنوندگان ماهانه$count';
  }

  @override
  String watchFeedEntityTooltip(String name) {
    return '$nameرا در ویدیوهای کوتاه کاوش کنید';
  }

  @override
  String get searchCategoriesFailedTitle => 'دسته ها بارگیری نشد';

  @override
  String get searchCategoriesFailedMessage =>
      'اتصال خود را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get searchFailedTitle => 'نتایج جستجو بارگیری نشد';

  @override
  String get searchFailedMessage =>
      'اتصال خود را بررسی کنید و دوباره امتحان کنید. نتایج بارگذاری شده شما در اینجا باقی خواهد ماند.';

  @override
  String searchNoResultsTitle(Object query) {
    return 'نتیجه ای برای \"$query\" یافت نشد';
  }

  @override
  String get searchNoResultsMessage =>
      'لطفا املا را بررسی کنید یا چیز دیگری را جستجو کنید.';

  @override
  String get searchFilterEmptyTitle => 'هیچ چیز در این دسته نیست';

  @override
  String get searchFilterEmptyMessage =>
      'برای مشاهده نتایج بیشتر، فیلتر دیگری را امتحان کنید.';

  @override
  String searchCategoryMix(Object name) {
    return 'میکس$name';
  }

  @override
  String searchCategoryMixDescription(Object name) {
    return 'بهترین$nameکه با حال و هوای تازه طراحی شده است.';
  }

  @override
  String get librarySearchHint => 'جستجو در کتابخانه شما';

  @override
  String get libraryCloseSearch => 'جستجو را ببندید';

  @override
  String get libraryCreatePlaylist => 'لیست پخش ایجاد کنید';

  @override
  String get libraryClearFilter => 'فیلتر را پاک کنید';

  @override
  String get librarySortRecent => 'اخیرا اضافه شده است';

  @override
  String get librarySortAlphabetical => 'حروف الفبا';

  @override
  String get libraryListView => 'نمای فهرستی';

  @override
  String get libraryGridView => 'نمای شبکه ای';

  @override
  String get libraryEmptyTitle => 'اینجا هنوز چیزی نیست';

  @override
  String get libraryEmptyMessage =>
      'لیست‌های پخش، هنرمندان و آلبوم‌های ذخیره‌شده در اینجا نمایش داده می‌شوند.';

  @override
  String libraryNewPlaylistName(Object number) {
    return 'لیست پخش من #$number';
  }

  @override
  String get playlistDelete => 'حذف لیست پخش';

  @override
  String get playlistLikedEmpty =>
      'آهنگ هایی که دوست دارید در اینجا ظاهر می شوند.\nبا ضربه زدن روی نماد قلب آهنگ ها را ذخیره کنید.';

  @override
  String get playlistOwnEmpty =>
      'بیایید چیزی برای لیست پخش شما پیدا کنیم.\nاز \"افزودن به لیست پخش\" از منوی هر آهنگ استفاده کنید.';

  @override
  String get playlistEmpty => 'این لیست پخش خالی است.';

  @override
  String get albumNoTracks => 'هیچ آهنگی برای این آلبوم موجود نیست.';

  @override
  String albumMoreBy(Object name) {
    return 'بیشتر توسط$name';
  }

  @override
  String get artistPopular => 'محبوب';

  @override
  String get artistNoPopular => 'هنوز آهنگ محبوبی وجود ندارد.';

  @override
  String get artistNoAlbums => 'هنوز هیچ آلبومی در دسترس نیست.';

  @override
  String get artistNoSongs => 'هنوز آهنگی موجود نیست';

  @override
  String get artistDiscography => 'دیسکوگرافی';

  @override
  String get artistFollow => 'دنبال کنید';

  @override
  String get artistFollowing => 'دنبال کردن';

  @override
  String get artistLatestRelease => 'آخرین نسخه';

  @override
  String get artistAlbums => 'آلبوم ها';

  @override
  String get artistSingles => 'تک آهنگ ها و EP ها';

  @override
  String get artistRelated => 'طرفداران هم لایک کنند';

  @override
  String get artistAbout => 'درباره';

  @override
  String get artistGoToRadio => 'به رادیو هنرمند بروید';

  @override
  String artistFeaturing(Object name) {
    return 'دارای$name';
  }

  @override
  String get artistDiscoveredOn => 'کشف شد';

  @override
  String get artistRadioUnavailable =>
      'هیچ رادیوی هنرمندی برای این هنرمند موجود نیست';

  @override
  String get artistRadioFailed =>
      'رادیو هنرمند راه‌اندازی نشد. بعداً دوباره امتحان کنید.';

  @override
  String artistMonthlyListeners(Object count) {
    return 'شنوندگان ماهانه$count';
  }

  @override
  String get playingFromPlaylist => 'پخش از لیست پخش';

  @override
  String get playingFromAlbum => 'پخش از آلبوم';

  @override
  String get playingFromArtist => 'پخش از هنرمند';

  @override
  String get playingFromSearch => 'پخش از جستجو';

  @override
  String get playingFromLibrary => 'بازی از کتابخانه شما';

  @override
  String get playingSong => 'پخش آهنگ';

  @override
  String get playingFromPodcast => 'پخش از پادکست';

  @override
  String get playingFromRadio => 'پخش از رادیو';

  @override
  String get playingFromQueue => 'بازی از صف';

  @override
  String get playingFromFeed => 'بازی از دیسکاوری';

  @override
  String get playingAutoplay => 'برای شما توصیه می شود';

  @override
  String get nowPlaying => 'در حال حاضر بازی';

  @override
  String get openNowPlaying => 'Now Playing را باز کنید';

  @override
  String get playerNothingPlayingTitle => 'هیچی بازی نمیکنه';

  @override
  String get playerNothingPlayingMessage =>
      'آهنگ، آلبوم یا لیست پخش را برای شروع گوش دادن انتخاب کنید.';

  @override
  String get playerIdleHint =>
      'چیزی در حال پخش نیست - چیزی را برای گوش دادن انتخاب کنید';

  @override
  String get playerThisDevice => 'گوش دادن در این دستگاه';

  @override
  String get playerShuffleOn => 'shuffle را فعال کنید';

  @override
  String get playerShuffleOff => 'shuffle را غیرفعال کنید';

  @override
  String get playerRepeatOn => 'تکرار را فعال کنید';

  @override
  String get playerRepeatOneOn => 'تکرار یک را فعال کنید';

  @override
  String get playerRepeatOff => 'تکرار را غیرفعال کنید';

  @override
  String get playerNext => 'بعدی';

  @override
  String get playerPrevious => 'قبلی';

  @override
  String get playerMute => 'بی صدا';

  @override
  String get playerUnmute => 'باصدا کردن';

  @override
  String get playerLyricsFullscreen => 'متن ترانه تمام صفحه';

  @override
  String get playerSwipeHint => 'برای تغییر آهنگ، اثر هنری را بکشید';

  @override
  String get playbackErrorSignIn => 'برای پخش موسیقی وارد شوید';

  @override
  String get playbackErrorWebSignIn =>
      'پخش کامل آهنگ ابتدا نیاز به ورود به وب دارد';

  @override
  String get webLoginAction => 'ورود به وب';

  @override
  String get webLoginSuccess => 'ورود به وب کامل شد - پخش کامل آهنگ آماده است';

  @override
  String playbackErrorUnavailable(Object track) {
    return '\"$track\" در حال حاضر در دسترس نیست';
  }

  @override
  String playbackErrorSkipped(Object track) {
    return '\"$track\" در حال حاضر در دسترس نیست، نادیده گرفته شد';
  }

  @override
  String playbackErrorNetwork(Object track) {
    return '\"$track\" بارگیری نشد. اتصال خود را بررسی کنید.';
  }

  @override
  String playbackErrorThrottled(Object track) {
    return 'Spotify درخواست ها را محدود می کند، بنابراین \"$track\" نمی تواند پخش شود. چند دقیقه دیگر دوباره امتحان کنید.';
  }

  @override
  String get playbackErrorRegionBlocked =>
      'شبکه شما در سرزمین اصلی چین خارج می شود، جایی که Spotify کار نمی کند. به یک گره خارج از کشور بروید و دوباره امتحان کنید';

  @override
  String get regionCheckSectionTitle => 'بررسی منطقه شبکه';

  @override
  String get regionCheckSectionSubtitle =>
      'قبل از ورود به سیستم یا بازی، محل خروج شبکه خود را تأیید کنید. سرزمین اصلی چین این لیست را متوقف می کند';

  @override
  String get regionCheckEnabled => 'فعال کردن بررسی منطقه';

  @override
  String get regionCheckEnabledHint =>
      'در حالت خاموش، هیچ چکی اجرا نمی‌شود و ورود و پخش مسدود نمی‌شود';

  @override
  String get regionCheckOnNetworkChange =>
      'وقتی شبکه تغییر کرد دوباره بررسی کنید';

  @override
  String get regionCheckOnNetworkChangeHint =>
      'پس از تعویض Wi-Fi یا پروکسی، دوباره شناسایی کنید. هنگامی که خاموش است، آخرین نتیجه تا زمان راه اندازی مجدد استفاده می شود';

  @override
  String get regionCheckSkipThisRun => 'تا راه اندازی بعدی از بررسی ها رد شوید';

  @override
  String get regionCheckSkipThisRunHint =>
      'فقط برای این اجرا اعمال می شود. شناسایی در پرتاب بعدی از سر گرفته می شود';

  @override
  String get playbackErrorRegionSkipAction => 'از این بار بگذر';

  @override
  String playbackErrorWidevine(Object track) {
    return 'رمزگشایی \"$track\" ممکن نیست: Widevine DRM در این دستگاه در دسترس نیست';
  }

  @override
  String playbackErrorFairPlay(Object track) {
    return 'رمزگشایی \"$track\" امکان پذیر نیست: این دستگاه نمی تواند جلسه FairPlay ایجاد کند';
  }

  @override
  String playbackErrorAutoPaused(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آهنگ پشت سر هم پخش نشدند، برای همین پخش متوقف شد',
      one: 'یک آهنگ پخش نشد، برای همین پخش متوقف شد',
    );
    return '$_temp0';
  }

  @override
  String get detailSignInRequired => 'وارد شوید تا ببینید اینجا چه خبر است';

  @override
  String get detailLoadFailed =>
      'این بارگیری نشد. اتصال خود را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get queueTitle => 'صف';

  @override
  String get queueNextInQueue => 'بعدی در صف';

  @override
  String get queueClear => 'صف را پاک کنید';

  @override
  String get queueNextUp => 'بعدی';

  @override
  String queueNextFrom(Object name) {
    return 'بعدی از:$name';
  }

  @override
  String get queueEmpty => 'هیچ چیز در صف بعدی نیست';

  @override
  String get lyricsTitle => 'متن ترانه';

  @override
  String get lyricsNotPlaying => 'بازی نکردن';

  @override
  String get lyricsNothingPlayingMessage =>
      'یک آهنگ را برای دیدن متن آن در اینجا پخش کنید.';

  @override
  String get lyricsUnavailableTitle => 'متن ترانه در دسترس نیست';

  @override
  String get lyricsUnavailableMessage =>
      'هنوز شعری برای این آهنگ نداریم\nاز موسیقی لذت ببرید!';

  @override
  String get lyricsUnsynced => 'این اشعار هنوز با آهنگ همگام نشده اند.';

  @override
  String get lyricsFromLrclib => 'متن ترانه از LRCLIB';

  @override
  String get lyricsFromQqMusic => 'متن ترانه از QQ Music';

  @override
  String get lyricsFromNetease => 'متن ترانه از NetEase Music';

  @override
  String get lyricsFromAmllTtml => 'متن ترانه از AMLL TTML';

  @override
  String get lyricsFromSpotify => 'متن ترانه از Spotify';

  @override
  String get lyricsImmersive => 'اشعار فراگیر';

  @override
  String get lyricsExpand => 'اشعار را گسترش دهید';

  @override
  String get lyricsCollapse => 'اشعار را جمع کن';

  @override
  String get lyricsExitImmersive => 'اشعار خروج (Esc)';

  @override
  String get lyricsFillScreen => 'صفحه را پر کنید (F11)';

  @override
  String get lyricsFillWindow => 'متناسب با پنجره (F11)';

  @override
  String get lyricsPinControls => 'پین کنترل ها (خودکار پنهان نشود)';

  @override
  String get lyricsUnpinControls => 'پین کنترل ها را بردارید';

  @override
  String get deviceConnectTitle => 'به یک دستگاه متصل شوید';

  @override
  String get deviceConnectShort => 'اتصال';

  @override
  String get deviceConnectDescription =>
      'Spotify Connect به شما امکان می دهد به طور یکپارچه به رایانه، تلفن یا بلندگوهای هوشمند خود استریم کنید.';

  @override
  String get deviceCurrent => 'دستگاه گوش دادن فعلی';

  @override
  String get deviceSpotifyConnect => 'اتصال Spotify';

  @override
  String get connectThisDevice => 'این دستگاه';

  @override
  String get connectTakeOver => 'به بازی در اینجا ادامه دهید';

  @override
  String connectPlayingOn(Object device) {
    return 'در حال پخش در$device';
  }

  @override
  String get connectOtherDevices => 'دستگاه دیگری را انتخاب کنید';

  @override
  String get connectNoDevices => 'دستگاه دیگری پیدا نشد';

  @override
  String get connectNoDevicesHint =>
      'Spotify را در تلفن، رایانه یا بلندگوی وارد شده به همان حساب باز کنید';

  @override
  String get connectUnavailable =>
      'برای کنترل Spotify در دستگاه های دیگر خود با روش دسکتاپ وارد شوید';

  @override
  String get connectConnecting => 'در حال اتصال به Spotify اتصال…';

  @override
  String get connectOffline => 'اتصال قطع شد، در حال تلاش مجدد…';

  @override
  String get connectSameNetwork => 'همین شبکه';

  @override
  String get connectCommandFailed =>
      'این کار نکرد: حساب‌های رایگان ممکن است از این اقدام از راه دور پشتیبانی نکنند';

  @override
  String connectVolumeUnsupported(String device) {
    return '$deviceاز کنترل صدا از راه دور پشتیبانی نمی کند';
  }

  @override
  String get connectVolume => 'حجم دستگاه';

  @override
  String get trackAddToPlaylist => 'به لیست پخش اضافه کنید';

  @override
  String get trackAddToQueue => 'به صف اضافه کنید';

  @override
  String get trackGoToAlbum => 'برو به آلبوم';

  @override
  String get trackGoToRadio => 'به رادیو آهنگ بروید';

  @override
  String get trackViewCredits => 'مشاهده اعتبار';

  @override
  String get creditsTitle => 'اعتبارات';

  @override
  String get creditsSources => 'منابع';

  @override
  String get creditsEmpty => 'هیچ عنوانی برای این آهنگ موجود نیست';

  @override
  String get radioUnavailable => 'هیچ رادیوی آهنگی برای این آهنگ موجود نیست';

  @override
  String trackGoToArtist(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رفتن به هنرمندان',
      one: 'رفتن به هنرمند',
    );
    return '$_temp0';
  }

  @override
  String get trackNewPlaylist => 'لیست پخش جدید';

  @override
  String get trackQuickAdd => 'اضافه کنید';

  @override
  String get trackQuickLike => 'مانند';

  @override
  String get trackQuickLiked => 'پسندید';

  @override
  String get toastLikeAdded => 'به آهنگ های پسندیده اضافه شد';

  @override
  String get toastLikeRemoved => 'از آهنگ های پسندیده حذف شد';

  @override
  String get toastAddedToQueue => 'به صف اضافه شد';

  @override
  String get shareCopyLink => 'لینک را کپی کنید';

  @override
  String get shareCopyUri => 'URI را کپی کنید';

  @override
  String get shareOpenWeb => 'وب را باز کنید';

  @override
  String get shareCopied => 'کپی شده است';

  @override
  String get shareEmbedTitle => 'جاسازی کنید';

  @override
  String get shareEmbedSubtitle =>
      'برای نمایش پخش کننده Spotify در HTML صفحه خود جایگذاری کنید';

  @override
  String get shareEmbedStandard => 'استاندارد';

  @override
  String get shareEmbedCompact => 'فشرده';

  @override
  String get shareEmbedDark => 'تاریک';

  @override
  String get shareEmbedCopy => 'کد را کپی کنید';

  @override
  String get shareEmbedUnavailable =>
      'سیستم WebView در دسترس نیست. همچنان می توانید کد جاسازی زیر را کپی کنید.';

  @override
  String get shareEmbedFailed =>
      'جاسازی Spotify بارگیری نشد. اتصال خود را بررسی کنید و دوباره امتحان کنید.';

  @override
  String toastAddedTo(Object name) {
    return 'به$nameاضافه شد';
  }

  @override
  String toastAddToPlaylistFailed(Object name) {
    return 'به$nameاضافه نشد. بعداً دوباره امتحان کنید.';
  }

  @override
  String toastAlreadyIn(Object name) {
    return 'در حال حاضر در$name';
  }

  @override
  String get createPlaylistTitle => 'به لیست پخش خود یک نام بدهید';

  @override
  String get createPlaylistHint => 'نام لیست پخش';

  @override
  String get createPlaylistDefaultName => 'لیست پخش من';

  @override
  String get settingsAppearanceSection => 'ظاهر';

  @override
  String get settingsThemeMode => 'موضوع';

  @override
  String get settingsThemeSystem => 'سیستم';

  @override
  String get settingsThemeLight => 'نور';

  @override
  String get settingsThemeDark => 'تاریک';

  @override
  String get settingsPureBlack => 'مشکی خالص';

  @override
  String get settingsPureBlackSubtitle =>
      'برای صرفه جویی در مصرف برق در صفحه نمایش های OLED از سیاه واقعی در حالت تاریک استفاده کنید';

  @override
  String get settingsAccentSection => 'رنگ تاکیدی';

  @override
  String get settingsAccentCustom => 'رنگ سفارشی';

  @override
  String get settingsDynamicAccent => 'آثار هنری آلبوم را مطابقت دهید';

  @override
  String get settingsDynamicAccentSubtitle =>
      'لهجه به دنبال آثار هنری چیزی است که در حال پخش است';

  @override
  String get settingsGlassSection => 'مواد';

  @override
  String get settingsGlassPreview => 'پیش نمایش شیشه ای';

  @override
  String get settingsGlassBlur => 'محو کردن';

  @override
  String get settingsGlassOpacity => 'کدورت';

  @override
  String get settingsGlassMaterial => 'مواد';

  @override
  String get settingsGlassMaterialLiquid => 'MD3E';

  @override
  String get settingsGlassMaterialHyper => 'شیشه با نور نرم (بتا)';

  @override
  String get settingsHyperGlassPreview => 'شیشه با نور نرم';

  @override
  String get settingsHyperBlurPreview => 'محو کردن';

  @override
  String get settingsHyperGlassNote =>
      'شیشه با نور ملایم (بتا): منوها، دیالوگ ها، صفحات پایین، نان تست، نوار پایین و پخش کننده از مواد HyperOS استفاده می کنند. سایه بان ها پس از راه اندازی در پس زمینه کامپایل می شوند.';

  @override
  String get settingsTextShapeSection => 'متن و شکل';

  @override
  String get settingsFontScale => 'اندازه متن';

  @override
  String get settingsFontPreview => 'درخشان ترین ستاره در آسمان شب';

  @override
  String get settingsCornerStyle => 'گوشه ها';

  @override
  String get settingsCornerRounded => 'گرد شده';

  @override
  String get settingsCornerStandard => 'استاندارد';

  @override
  String get settingsCornerSquare => 'مربع';

  @override
  String get settingsPlaybackSection => 'پخش';

  @override
  String get settingsAutoplay => 'پخش خودکار';

  @override
  String get settingsAutoplaySubtitle =>
      'وقتی موسیقی شما تمام شد، به پخش آهنگ های مشابه ادامه دهید';

  @override
  String get settingsGestureSection => 'حرکات تند کشیدن';

  @override
  String get settingsCategoryAccount => 'حساب و اتصال';

  @override
  String get settingsCategoryPlayback => 'پخش و متن ترانه';

  @override
  String get settingsCategoryAppearance => 'ظاهر و زبان';

  @override
  String get settingsCategoryStorage => 'ذخیره سازی و پشتیبان گیری';

  @override
  String get settingsCategoryStartup => 'راه اندازی و میانبرها';

  @override
  String get settingsCategoryAbout => 'اطلاعات برنامه';

  @override
  String get settingsSmartPrevious => 'قبلی هوشمند';

  @override
  String get settingsSmartPreviousSubtitle =>
      'در 3.5 ثانیه اول، قبلی به آهنگ قبلی می رود. پس از آن آهنگ فعلی را دوباره راه اندازی می کند';

  @override
  String get settingsSwipePlayNext =>
      'برای پخش بعدی، انگشت خود را به سمت راست بکشید';

  @override
  String get settingsSwipePlayNextSubtitle =>
      'برای پخش آهنگ بعدی، انگشت خود را به سمت راست در لیست‌های پخش و آلبوم‌ها بکشید';

  @override
  String get settingsSwipeLibrary =>
      'برای افزودن به کتابخانه، انگشت خود را به چپ بکشید';

  @override
  String get settingsSwipeLibrarySubtitle =>
      'آهنگی را به سمت چپ در لیست‌های پخش و آلبوم‌ها بکشید تا آن را ذخیره کنید یا از آهنگ‌های پسندیده Spotify خود حذف کنید.';

  @override
  String get settingsLyricsKeepAwake =>
      'صفحه نمایش را برای اشعار روشن نگه دارید';

  @override
  String get settingsLyricsKeepAwakeSubtitle =>
      'وقتی متن آهنگ باز است، صفحه نمایش خاموش نمی شود. نمایش یک تصویر برای مدت طولانی می تواند باعث سوختن صفحه نمایش های OLED شود';

  @override
  String get settingsLyricsKeepAwakeWarningTitle =>
      'صفحه نمایش برای اشعار روشن بماند؟';

  @override
  String get settingsLyricsKeepAwakeWarningMessage =>
      'در حالی که متن آهنگ باز است، صفحه نمایش روشن می ماند و به خودی خود خاموش نمی شود، که همچنین باتری بیشتری مصرف می کند.\n\nدر صفحه‌های OLED/AMOLED، نشان دادن یک تصویر برای مدت طولانی (مانند پس‌زمینه متن ترانه یا دکمه‌ها) می‌تواند یک تصویر شبح دائمی به جا بگذارد که به عنوان burn-in شناخته می‌شود. متن ترانه را ببندید یا گوشی خود را قفل کنید وقتی از آن استفاده نمی کنید.';

  @override
  String get settingsLyricsKeepAwakeEnable => 'به هر حال روشن کن';

  @override
  String get settingsLyricsRhythm => 'پس‌زمینه متن آهنگ به دنبال آن است';

  @override
  String get settingsLyricsRhythmSubtitle =>
      'در حالی که موسیقی پخش می شود، هر ضرب یک نقطه جدید از پس زمینه اشعار را در رنگ های جلد روشن می کند و آن را به همراه می چرخاند. هنگامی که مکث می شود، آزادانه مانند قبل جریان می یابد';

  @override
  String get toastPlayNext => 'پخش بعدی';

  @override
  String get settingsPauseAfterFailures =>
      'زمانی که آهنگ ها مدام شکست می خورند، مکث کنید';

  @override
  String settingsPauseAfterFailuresSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'توقف رد شدن خودکار بعد از $count آهنگ غیرقابل پخش پشت سر هم',
      one: 'توقف رد شدن خودکار بعد از 1 آهنگ غیرقابل پخش',
    );
    return '$_temp0';
  }

  @override
  String get settingsMotionSection => 'حرکت';

  @override
  String get settingsReduceMotion => 'حرکت را کاهش دهید';

  @override
  String get settingsReduceMotionSubtitle =>
      'پس‌زمینه‌های جاری، انتقال‌ها و انیمیشن‌های شناور را خاموش می‌کند';

  @override
  String get settingsIncreaseContrast => 'کنتراست را افزایش دهید';

  @override
  String get settingsIncreaseContrastSubtitle =>
      'کنتراست رنگ را بین پیش زمینه و پس زمینه افزایش دهید. صفحات آلبوم از پس زمینه معمولی استفاده می کنند.';

  @override
  String get settingsPowerSaving => 'صرفه جویی در مصرف برق';

  @override
  String get settingsPowerSavingSubtitle =>
      'شیشه از یک پر مات استفاده می کند و پس زمینه اشعار جریان نمی یابد. اسکرول غزل و جلوه ها باقی می ماند';

  @override
  String get settingsFrameRate => 'محدودیت نرخ فریم';

  @override
  String get settingsFrameRateSubtitle =>
      'مقادیر پایین‌تر به‌طور محسوسی مصرف GPU را کاهش می‌دهد. سرعت انیمیشن بدون تغییر است';

  @override
  String get settingsFrameRateFollow => 'نمایش';

  @override
  String get settingsFrameRateCustom => 'سفارشی';

  @override
  String settingsFrameRateValue(Object fps) {
    return '$fpsفریم در ثانیه';
  }

  @override
  String get settingsResetAppearance => 'بازنشانی ظاهر';

  @override
  String get settingsCustomColorTitle => 'رنگ تاکیدی سفارشی';

  @override
  String get settingsHue => 'رنگ';

  @override
  String get settingsSaturation => 'اشباع';

  @override
  String get settingsBrightness => 'روشنایی';

  @override
  String get settingsLanguageSection => 'زبان';

  @override
  String get settingsLanguage => 'زبان برنامه';

  @override
  String get settingsLanguageSubtitle =>
      'همچنین متن ارائه شده توسط Spotify، مانند عناوین فید خانگی را تغییر می دهد';

  @override
  String get settingsLanguageSystem => 'سیستمی';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsLanguageFa => 'فارسی';

  @override
  String get settingsStorageSection => 'ذخیره سازی';

  @override
  String get settingsAudioCache => 'حافظه پنهان صوتی';

  @override
  String settingsAudioCacheUsage(Object limit, Object used) {
    return '$usedاز$limitاستفاده شده است';
  }

  @override
  String get settingsAudioCacheCalculating => 'در حال محاسبه…';

  @override
  String get settingsAudioCacheLimit => 'محدودیت حافظه پنهان';

  @override
  String get settingsAudioCacheLimitSubtitle =>
      'آهنگ‌هایی که برای طولانی‌ترین مدت پخش نکرده‌اید ابتدا حذف می‌شوند';

  @override
  String get settingsClearAudioCache => 'حافظه پنهان صدا را پاک کنید';

  @override
  String get settingsClearAudioCacheTitle => 'حافظه پنهان صدا پاک شود؟';

  @override
  String get settingsClearAudioCacheMessage =>
      'آهنگ های دانلود شده حذف می شوند و با پخش دوباره آن ها دانلود می شوند. آهنگی که در حال پخش است حفظ می شود.';

  @override
  String settingsAudioCacheCleared(Object size) {
    return '$sizeآزاد شده';
  }

  @override
  String get settingsLyricsSection => 'متن ترانه';

  @override
  String get settingsLyricsFocusPosition => 'موقعیت خط فعلی';

  @override
  String get settingsLyricsFocusPositionSubtitle =>
      'خط فعلی را در ناحیه اشعار قابل مشاهده تنظیم کنید. مقادیر بالاتر آن را پایین می آورد.';

  @override
  String get lyricsTranslationFromNetease => 'ترجمه از جامعه NetEase Music';

  @override
  String get lyricsTranslationFromQqMusic => 'ترجمه از QQ Music';

  @override
  String get lyricsTranslationFromAmllTtml => 'ترجمه از AMLL TTML';

  @override
  String get settingsLyricsSize => 'اندازه متن ترانه';

  @override
  String get settingsLyricsAlign => 'تراز';

  @override
  String get settingsLyricsAlignLeft => 'سمت چپ';

  @override
  String get settingsLyricsAlignCenter => 'مرکز';

  @override
  String get settingsLyricsImmersiveScreen =>
      'اشعار تمام صفحه صفحه را پر می کند';

  @override
  String get settingsLyricsImmersiveScreenSubtitle =>
      'وقتی خاموش هستند، فقط پنجره را پر می کنند. برای جابجایی، F11 را در اشعار تمام صفحه فشار دهید';

  @override
  String get settingsLyricsFallback => 'اشعار از دست رفته را پر کنید';

  @override
  String get settingsLyricsFallbackSubtitle =>
      'هنگامی که Spotify اشعار همگام‌سازی شده زمانی ندارد، آنها را از کتابخانه باز LRCLIB به زبان اصلی آهنگ دریافت کنید.';

  @override
  String get settingsLyricsSourceOrder => 'اولویت منبع ترانه';

  @override
  String get settingsLyricsSourceOrderSubtitle =>
      'برای مرتب کردن مجدد دسته را بکشید. ابتدا منابع بالاتر امتحان می شوند. اشعار اصلی و ترجمه‌های چینی هر دو در منابع به این ترتیب جستجو می‌شوند.';

  @override
  String get settingsLyricsSourceAmllTtml => 'AMLL TTML';

  @override
  String get settingsLyricsSourceSpotify => 'Spotify';

  @override
  String get settingsLyricsSourceQqMusic => 'QQ Music';

  @override
  String get settingsLyricsSourceNetease => 'NetEase Music';

  @override
  String get settingsLyricsSourceLrclib => 'LRCLIB';

  @override
  String get settingsLyricsSourceRoleAmllTtml =>
      'متن ترانه، ترجمه و تلفظ کلمه به کلمه';

  @override
  String get settingsLyricsSourceRoleSpotify => 'اشعار اصلی، ترجمه داخلی';

  @override
  String get settingsLyricsSourceRoleLrclib => 'متن اصلی و ترجمه';

  @override
  String get settingsLyricsSourceRoleCommunity =>
      'اشعار کلمه به کلمه، ترجمه و تلفظ چینی';

  @override
  String get settingsLyricsSourceDisabled =>
      'در پر کردن اشعار از دست رفته خاموش شد';

  @override
  String get settingsLyricsSourceDrag => 'برای سفارش مجدد بکشید';

  @override
  String get settingsLyricsBilingual => 'ترجمه های ترانه های جامعه';

  @override
  String get settingsLyricsBilingualSubtitle =>
      'ترجمه‌های چینی را از QQ Music، سپس NetEase و در نهایت LRCLIB زمانی که بازگشت مجدد روشن است، از قبل بارگیری کنید. اشعار نوار وظیفه نیز از آنها استفاده می کنند. خاموش کردن آن همچنان امکان جستجوی دستی و خودکار را فراهم می کند. عنوان آهنگ و هنرمند به منابع ارسال شده است.';

  @override
  String get settingsTaskbarLyricsSection => 'اشعار نوار وظیفه';

  @override
  String get settingsTaskbarLyrics => 'نمایش اشعار در نوار وظیفه';

  @override
  String get settingsTaskbarLyricsSubtitle =>
      'در سمت چپ هنگامی که نمادهای نوار وظیفه در مرکز قرار دارند، یا در سمت چپ سینی سیستم در صورت تراز چپ نشان داده می شود. در نوار وظیفه عمودی متوقف شد. برای کنترل‌های پخش، نشانگر را نگه دارید، برای باز کردن میلاد موزیک کلیک کنید، برای بارگیری مجدد اشعار کلیک راست کنید';

  @override
  String get settingsTaskbarLyricsColor => 'رنگ متن';

  @override
  String get settingsTaskbarLyricsCustomColor => 'رنگ سفارشی';

  @override
  String get settingsTaskbarLyricsChangeColor => 'تغییر دهید';

  @override
  String get settingsTaskbarLyricsOpacity => 'کدورت';

  @override
  String get settingsTaskbarLyricsFontSize => 'اندازه فونت';

  @override
  String get settingsHomeWidgetsSection => 'ویجت های صفحه اصلی';

  @override
  String get settingsHomeWidgetsSubtitle =>
      'در HyperOS، میلاد موزیک را در زیر ویجت‌های Android در پایین فهرست ابزارک پیدا کنید، یا روی افزودن اینجا ضربه بزنید تا مستقیماً یکی را قرار دهید. برای تغییر اندازه آن را طولانی فشار دهید';

  @override
  String get homeWidgetNowPlaying => 'اکنون در حال پخش نوار';

  @override
  String get homeWidgetNowPlayingDesc =>
      'نوار باریک با آثار هنری، عنوان و قبلی / پخش / بعدی. 4×1 به طور پیش فرض';

  @override
  String get homeWidgetAlbumCard => 'کارت آلبوم';

  @override
  String get homeWidgetAlbumCardDesc =>
      'آثار هنری بزرگ با رنگ‌هایی که از روی جلد انتخاب شده‌اند. 4×2 به طور پیش فرض';

  @override
  String get homeWidgetCover => 'پوشش';

  @override
  String get homeWidgetCoverDesc =>
      'آثار هنری کامل با دکمه پخش. 2×2 به طور پیش فرض';

  @override
  String get homeWidgetUpNext => 'بعدی';

  @override
  String get homeWidgetUpNextDesc =>
      'مسیر فعلی و صف. روی یک ردیف ضربه بزنید تا آن را پخش کنید. 4×3 به طور پیش فرض';

  @override
  String get homeWidgetAdd => 'اضافه کنید';

  @override
  String get homeWidgetPinUnsupported =>
      'این راه‌انداز نمی‌تواند ویجت‌هایی را از برنامه‌ها اضافه کند. صفحه اصلی را طولانی فشار دهید و آن را از لیست ویجت اضافه کنید';

  @override
  String get settingsCopyLog => 'گزارش تشخیصی را کپی کنید';

  @override
  String get settingsCopyLogSubtitle =>
      'هنگام گزارش مشکل آن را جایگذاری کنید. شامل سوابق اجرا، بدون رمز عبور';

  @override
  String get settingsCopyLogDone => 'گزارش در کلیپ بورد کپی شد';

  @override
  String get settingsCopyLogEmpty => 'هنوز گزارشی وجود ندارد';

  @override
  String get settingsExportLog => 'صادرات گزارش تشخیصی';

  @override
  String get settingsExportLogSubtitle =>
      'گزارش کامل زمان اجرا را به عنوان یک فایل .log یا .txt ذخیره کنید';

  @override
  String get settingsExportLogFormat => 'فرمت صادرات را انتخاب کنید';

  @override
  String settingsExportLogDone(String path) {
    return 'گزارش صادر شده:$path';
  }

  @override
  String get settingsExportLogFailed => 'گزارش صادر نشد';

  @override
  String get taskbarLyricsColorAuto => 'خودکار';

  @override
  String get taskbarLyricsColorWhite => 'سفید';

  @override
  String get taskbarLyricsColorBlack => 'مشکی';

  @override
  String get taskbarLyricsColorAccent => 'لهجه';

  @override
  String get taskbarLyricsColorCustom => 'سفارشی';

  @override
  String get taskbarLyricsMenuOpen => 'میلاد موزیک را باز کنید';

  @override
  String get taskbarLyricsMenuRefetch => 'بارگیری مجدد اشعار';

  @override
  String get taskbarLyricsMenuDisable => 'اشعار نوار وظیفه را خاموش کنید';

  @override
  String get taskbarLyricsPreviewLine1 =>
      'هنگام پخش آهنگ، اشعار به اینجا پیمایش می کنند';

  @override
  String get taskbarLyricsPreviewLine2 =>
      'برای پرش یا مکث، نشانگر را نگه دارید';

  @override
  String get taskbarLyricsPreviewLine3 => 'رنگ و کدورت فورا اعمال می شود';

  @override
  String get settingsOff => 'خاموش';

  @override
  String get settingsNormalize => 'نرمال کردن حجم';

  @override
  String get settingsNormalizeSubtitle =>
      'از داده‌های بلندی صدای Spotify برای کاهش آهنگ‌های بلند به سطح ثابت استفاده می‌کند.';

  @override
  String get settingsVolumeGain => 'افزایش حجم';

  @override
  String get settingsVolumeGainSubtitle =>
      'وقتی صدای همه چیز زیاد است، مثلاً روی هدفون، آن را روشن کنید تا خروجی کلی را کاهش دهید';

  @override
  String get settingsVolumeGainAmount => 'مقدار به دست آورید';

  @override
  String settingsDecibels(Object value) {
    return '$valueدسی بل';
  }

  @override
  String get settingsFade => 'محو شدن بین آهنگ ها';

  @override
  String get settingsFadeSubtitle =>
      'در پایان یک آهنگ محو می شود و آهنگ بعدی محو می شود';

  @override
  String settingsSeconds(Object count) {
    return '${count}s';
  }

  @override
  String get settingsStartupSection => 'راه اندازی';

  @override
  String get settingsStartPage => 'در هنگام راه اندازی باز شود';

  @override
  String get settingsStartPageHome => 'صفحه اصلی';

  @override
  String get settingsStartPageLibrary => 'کتابخانه';

  @override
  String get settingsStartPageLast => 'صفحه آخر';

  @override
  String get settingsDefaultRepeat => 'حالت تکرار پیش فرض';

  @override
  String get settingsDefaultRepeatSubtitle =>
      'حالت تکرار به طور پیش‌فرض هنگام تعویض لیست پخش یا آلبوم اعمال می‌شود';

  @override
  String get settingsRepeatOff => 'بدون تکرار';

  @override
  String get settingsRepeatList => 'تکرار لیست';

  @override
  String get settingsRepeatTrack => 'آهنگ را تکرار کنید';

  @override
  String get settingsRememberWindow =>
      'اندازه و موقعیت پنجره را به خاطر بسپارید';

  @override
  String get settingsRememberWindowSubtitle =>
      'در راه اندازی بعدی بازیابی شد. اگر صفحه‌ای که روی آن بود از بین رفته است، دوباره در مرکز قرار می‌گیرد';

  @override
  String get settingsSpotifyLinks =>
      'لینک های Spotify را با میلاد موزیک باز کنید';

  @override
  String get settingsSpotifyLinksSubtitle =>
      'spotify: پیوندهایی که در مرورگر یا برنامه دیگری کلیک شده اند در میلاد موزیک پخش می شوند';

  @override
  String settingsSpotifyLinksOther(Object app) {
    return 'در حال حاضر توسط$appباز شده است';
  }

  @override
  String get settingsSpotifyLinksSystem =>
      'برنامه‌های پیش‌فرض Windows دارای برنامه دیگری هستند که برای spotify انتخاب شده‌اند: پیوندها. میلاد موزیک را در آنجا انتخاب کنید.';

  @override
  String get settingsConnectSection => 'اتصال Spotify';

  @override
  String get settingsConnectEnabled => 'اتصال Spotify را فعال کنید';

  @override
  String get settingsConnectEnabledSubtitle =>
      'نمایش و کنترل پخش در دستگاه های دیگر شما';

  @override
  String get settingsConnectDeviceName => 'نام دستگاه';

  @override
  String get settingsConnectDeviceNameSubtitle =>
      'نحوه نمایش Milad Music در لیست دستگاه های دیگر شما. برای پیش فرض خالی بگذارید';

  @override
  String get settingsConnectUseDeviceName => 'از نام دستگاه استفاده کنید';

  @override
  String get settingsConnectReportOnLaunch => 'همگام سازی پخش هنگام راه اندازی';

  @override
  String get settingsConnectReportOnLaunchSubtitle =>
      'آهنگ فعلی میلاد موزیک را به محض باز شدن، حتی قبل از پخش، در دستگاه‌های دیگر خود نشان دهید (یک جلسه بی‌کار را می‌گیرد)';

  @override
  String get settingsRemoteLyricsLead => 'اشعار از راه دور سرب';

  @override
  String get settingsRemoteLyricsLeadSubtitle =>
      'وقتی دستگاه دیگری در حال پخش است: اگر اشعار از آواز عقب افتاد آن را بلند کنید، اگر جلوتر رفت آن را پایین بیاورید';

  @override
  String get settingsNetworkSection => 'شبکه';

  @override
  String get settingsProxy => 'پروکسی';

  @override
  String get settingsProxySystem => 'سیستم';

  @override
  String get settingsProxyNone => 'هیچ کدام';

  @override
  String get settingsProxyManual => 'دستی';

  @override
  String settingsProxySystemDetected(Object endpoint) {
    return 'پروکسی سیستم:$endpoint';
  }

  @override
  String get settingsProxySystemEmpty =>
      'هیچ پراکسی سیستم تنظیم نشده است - اتصال مستقیم';

  @override
  String get settingsProxySystemAuto =>
      'سیستم از یک پیکربندی خودکار پراکسی (PAC / تشخیص خودکار) استفاده می کند';

  @override
  String get settingsProxyNoneSubtitle =>
      'همه درخواست ها به طور مستقیم و بدون پروکسی متصل می شوند';

  @override
  String get settingsProxyManualSubtitle =>
      'آدرس و پورت یک پراکسی HTTP را وارد کنید';

  @override
  String get settingsProxyServer => 'سرور پروکسی';

  @override
  String get settingsProxyHostHint => '127.0.0.1';

  @override
  String get settingsProxyPortHint => 'بندر';

  @override
  String get settingsProxyInvalid =>
      'یک آدرس معتبر و یک پورت بین 1 تا 65535 وارد کنید';

  @override
  String get settingsProxyAuth => 'احراز هویت پروکسی (اختیاری)';

  @override
  String get settingsProxyUsernameHint => 'نام کاربری';

  @override
  String get settingsProxyPasswordHint => 'رمز عبور';

  @override
  String get settingsProxyUsernameInvalid =>
      'نام کاربری نمی تواند حاوی دو نقطه (:) باشد. نام کاربری را از رمز عبور جدا می کند، بنابراین پروکسی اعتبارنامه را رد می کند';

  @override
  String get settingsProxyAuthIncomplete =>
      'HTTPS می تواند از اعتبارنامه های یک طرفه استفاده کند. احراز هویت پراکسی HTTP به هر دو فیلد نیاز دارد';

  @override
  String get settingsProxyTest => 'تست اتصال';

  @override
  String get settingsProxyTesting => 'در حال اتصال به Spotify…';

  @override
  String settingsProxyTestOk(Object ms) {
    return 'متصل در${ms}ms';
  }

  @override
  String settingsProxyTestFailed(Object error) {
    return 'اتصال ناموفق بود:$error';
  }

  @override
  String get settingsProxyFootnote =>
      'فقط پراکسی های HTTP پشتیبانی می شوند (پورت ترکیبی Clash یا v2rayN کار می کند). یک پروکسی دستی ممکن است از نام کاربری و رمز عبور استفاده کند، به عنوان مثال. یک رله خود میزبان صفحه ورود همیشه از پروکسی سیستم پیروی می کند.';

  @override
  String get settingsPrivacySection => 'حریم خصوصی';

  @override
  String get settingsClearSearchHistory => 'تاریخچه جستجو را پاک کنید';

  @override
  String settingsSearchHistoryCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جستجو',
      one: '1 جستجو',
    );
    return '$_temp0';
  }

  @override
  String get settingsSearchHistoryEmpty => 'سابقه جستجو وجود ندارد';

  @override
  String get settingsClearLyricsCache => 'کش اشعار را پاک کنید';

  @override
  String get settingsClearLyricsCacheSubtitle =>
      'متن ترانه دوباره از Spotify واکشی خواهد شد';

  @override
  String get settingsCleared => 'پاک شد';

  @override
  String get settingsAboutSection => 'درباره';

  @override
  String get settingsVersion => 'نسخه';

  @override
  String get shortcutEditHint =>
      'برای تغییر روی یک میانبر کلیک کنید و کلیدهای جدید را فشار دهید. Esc لغو می شود، Backspace پاک می شود.';

  @override
  String get shortcutPressKeys => 'کلیدها را فشار دهید…';

  @override
  String get shortcutNone => 'تنظیم نشده است';

  @override
  String get shortcutNeedsModifier =>
      'باید شامل Ctrl، Alt یا Win باشد، مگر اینکه یک کلید تابع (F1-F24) باشد.';

  @override
  String get shortcutUnsupportedKey =>
      'این کلید را نمی توان به عنوان یک میانبر جهانی ثبت کرد. یکی دیگر را امتحان کنید.';

  @override
  String shortcutConflict(Object action) {
    return 'قبلاً توسط \"$action\" استفاده شده است.';
  }

  @override
  String get shortcutGlobalSection => 'میانبرهای جهانی';

  @override
  String get shortcutGlobalHint =>
      'وقتی پنجره در پس‌زمینه است، پخش را کنترل کنید.';

  @override
  String shortcutGlobalFailed(Object actions) {
    return 'این میانبرهای سراسری ثبت نشد، ممکن است برنامه دیگری از آنها استفاده کند:$actions';
  }

  @override
  String get shortcutResetAll => 'به حالت پیش فرض بازنشانی کنید';

  @override
  String get settingsCloseToTray => 'سینی را به حداقل برسانید';

  @override
  String get settingsCloseToTraySubtitle =>
      'پس از بستن پنجره، بدون توقف موسیقی، به کار در سینی سیستم ادامه دهید.';

  @override
  String get trayShow => 'نمایش میلاد موزیک';

  @override
  String get trayQuit => 'ترک کنید';

  @override
  String get settingsShortcuts => 'میانبرهای صفحه کلید';

  @override
  String get settingsLicenses => 'مجوزهای منبع باز';

  @override
  String get shortcutPlayPause => 'پخش / مکث';

  @override
  String get shortcutNext => 'آهنگ بعدی';

  @override
  String get shortcutPrevious => 'آهنگ قبلی';

  @override
  String get shortcutVolumeUp => 'افزایش صدا';

  @override
  String get shortcutVolumeDown => 'کاهش صدا';

  @override
  String get shortcutShuffle => 'مخلوط کردن';

  @override
  String get shortcutRepeat => 'تغییر حالت تکرار';

  @override
  String get shortcutSearch => 'جستجو کنید';

  @override
  String get shortcutBack => 'برگشت';

  @override
  String get shortcutForward => 'به جلو';

  @override
  String get shortcutImmersive => 'متن ترانه تمام صفحه';

  @override
  String get shortcutImmersiveMode =>
      'در اشعار تمام صفحه: پر کردن صفحه / پنجره';

  @override
  String get shortcutExitImmersive => 'از اشعار تمام صفحه خارج شوید';

  @override
  String get accountTitle => 'حساب Spotify';

  @override
  String get accountSignedOutMessage =>
      'برای همگام سازی کتابخانه خود وارد شوید';

  @override
  String get accountSignIn => 'وارد شوید';

  @override
  String get accountSignOut => 'از سیستم خارج شوید';

  @override
  String get accountSignOutTitle => 'خروج از سیستم؟';

  @override
  String get accountSignOutMessage =>
      'لاگین ذخیره شده و حافظه پنهان کتابخانه شما از این دستگاه حذف خواهد شد. باید دوباره وارد شوید.';

  @override
  String get accountSignOutConfirm => 'از سیستم خارج شوید';

  @override
  String get sleepTimer => 'تایمر خواب';

  @override
  String sleepTimerMinutes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه',
      one: '1 دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerHour => '1 ساعت';

  @override
  String get sleepTimerEndOfTrack => 'پایان مسیر';

  @override
  String get sleepTimerOff => 'تایمر را خاموش کنید';

  @override
  String sleepTimerRemaining(Object time) {
    return 'تایمر خواب:$timeسمت چپ';
  }

  @override
  String get sleepTimerEndOfTrackActive => 'تایمر خواب: مکث در پایان مسیر';

  @override
  String toastSleepTimerSet(Object label) {
    return 'مجموعه تایمر خواب:$label';
  }

  @override
  String get toastSleepTimerOff => 'تایمر خواب خاموش است';

  @override
  String shortcutOnHoveredTrack(Object action) {
    return 'آهنگ شناور شده:$action';
  }

  @override
  String get trackColumnTitle => 'عنوان';

  @override
  String get trackColumnArtist => 'هنرمند';

  @override
  String get trackColumnAlbum => 'آلبوم';

  @override
  String get trackColumnAddedAt => 'تاریخ اضافه شدن';

  @override
  String get trackColumnDuration => 'مدت زمان';

  @override
  String get trackSortBy => 'مرتب سازی بر اساس';

  @override
  String get trackSortCustom => 'سفارش سفارشی';

  @override
  String get trackViewAs => 'مشاهده به عنوان';

  @override
  String get trackViewList => 'فهرست کنید';

  @override
  String get trackViewCompact => 'فشرده';

  @override
  String get trackSearchHint => 'جستجو در لیست پخش';

  @override
  String get trackSearchClose => 'جستجو را ببندید';

  @override
  String trackSearchNoResults(Object query) {
    return '\"$query\" پیدا نشد';
  }

  @override
  String get addedToday => 'امروز';

  @override
  String addedDaysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز پیش',
      one: '1 روز پیش',
    );
    return '$_temp0';
  }

  @override
  String addedWeeksAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count هفته پیش',
      one: '1 هفته پیش',
    );
    return '$_temp0';
  }

  @override
  String get settingsGateway => 'دروازه Spotify';

  @override
  String get settingsGatewayDescription =>
      'به APIها، رسانه های Spotify متصل شوید و از طریق سرور خود متصل شوید. ورود به مرورگر در Spotify باقی می ماند. پس از ذخیره برای اتصالات جدید اعمال می شود.';

  @override
  String get settingsGatewayUrl => 'دروازه URL (شامل مسیر)';

  @override
  String get settingsGatewayUser => 'نام کاربری دروازه';

  @override
  String get settingsGatewayPassword => 'رمز عبور دروازه';

  @override
  String get settingsGatewayInvalid =>
      'یک HTTPS URL معتبر با یک بخش مسیر، نام کاربری و رمز عبور وارد کنید.';

  @override
  String get settingsApply => 'ذخیره کنید';

  @override
  String get settingsCacheLocation => 'مکان کش';

  @override
  String get settingsAudioCacheLocation => 'مکان حافظه پنهان صوتی';

  @override
  String get settingsArtworkCacheLocation => 'مکان حافظه پنهان آثار هنری';

  @override
  String get settingsLyricsCacheLocation => 'محل ذخیره متن ترانه ها';

  @override
  String get settingsCacheAppData => 'داده های برنامه (AppData)';

  @override
  String get settingsCacheApplication => 'دایرکتوری برنامه نصب / قابل حمل';

  @override
  String get settingsCacheCustom => 'دایرکتوری سفارشی';

  @override
  String get settingsClearAllCache => 'تمام کش ها را پاک کنید';

  @override
  String get settingsClearAllCacheHelp =>
      'صدا، آثار هنری، اشعار و حافظه پنهان موقت مرورگر را پاک کنید. ورود به سیستم، تنظیمات، کتابخانه و تاریخچه پخش شما، و همچنین صدا در حال استفاده یا دانلود حفظ می شود.';

  @override
  String get settingsCacheLocationHelp =>
      'کش های موجود منتقل می شوند و پس از تأیید، نسخه های اصلی حذف می شوند. صدای در حال استفاده یا دانلود پس از انتشار منتقل می شود. مکان‌های سفارشی از پوشه Milad MusicCache در فهرست انتخاب‌شده استفاده می‌کنند.';

  @override
  String settingsCacheMigrated(int files, int deferred, int failed) {
    return 'فایل های$filesمنتقل شده. $deferredدر حال استفاده؛ $failedناموفق';
  }

  @override
  String settingsCacheCleared(String size, int deferred, int failed) {
    return '$sizeآزاد شده ; $deferredدر حال استفاده؛ $failedناموفق';
  }

  @override
  String get settingsCacheLocationInvalid =>
      'دایرکتوری قابل نوشتن نیست یا مسیر نامعتبر است. دایرکتوری محلی را انتخاب کنید که برنامه بتواند به آن دسترسی داشته باشد.';

  @override
  String get settingsCacheLocationSaved => 'مکان حافظه پنهان به روز شد';

  @override
  String get settingsCacheLocationHint => 'مسیر دایرکتوری مطلق';

  @override
  String get settingsCacheChooseDirectory => 'پوشه را انتخاب کنید';

  @override
  String get settingsCachePickerFailed =>
      'انتخابگر پوشه باز نشد. دوباره امتحان کنید یا مسیری را وارد کنید.';

  @override
  String get settingsGatewayAutomatic => 'سوئیچ دروازه به صورت خودکار';

  @override
  String get settingsGatewayAutomaticHelp =>
      'با استفاده از تنظیمات پراکسی فعلی شما، کشور/منطقه خروجی را از طریق Cloudflare هنگام راه‌اندازی، تغییرات شبکه، رزومه و هر 2 دقیقه بررسی می‌کند. اگر یک چک ناموفق باشد، مسیر فعلی باقی می‌ماند.';

  @override
  String get settingsGatewayDirectCountries =>
      'کشورها/مناطق مجاز به اتصال مستقیم هستند';

  @override
  String get settingsGatewayDirectCountriesHelp =>
      'کدهای دو حرفی اختیاری که با کاما یا فاصله از هم جدا شده اند. خالی: فقط CN از دروازه استفاده می کند و بقیه مستقیماً متصل می شوند. پر شده: فقط کشورها/مناطق فهرست شده مستقیماً به هم متصل می شوند و بقیه از دروازه استفاده می کنند.';

  @override
  String get settingsGatewayCountriesInvalid =>
      'از کدهای دو حرفی کشور/منطقه، به عنوان مثال US، JP، HK استفاده کنید.';

  @override
  String get settingsGatewayLookupFailed =>
      'جستجوی کشور/منطقه ناموفق بود. حفظ مسیر فعلی';

  @override
  String get settingsGatewayCountryPending =>
      'در انتظار کشور/منطقه شبکه؛ حفظ مسیر فعلی';

  @override
  String settingsGatewayCountryStatus(String country, String route) {
    return 'کشور/منطقه شبکه:$country·$route';
  }

  @override
  String get settingsGatewayRouteProxy => 'دروازه فعال شد';

  @override
  String get settingsGatewayRouteDirect => 'ارتباط مستقیم';

  @override
  String get settingsGatewayRecheck => 'کشور/منطقه را دوباره بررسی کنید';

  @override
  String get lyricsTranslate => 'نمایش ترجمه';

  @override
  String get lyricsCancelTranslation => 'مخفی کردن ترجمه';

  @override
  String get lyricsTranslationFailed =>
      'ترجمه ها پیدا نشد. برای امتحان مجدد ضربه بزنید';

  @override
  String get lyricsTranslating => 'یافتن ترجمه · برای لغو ضربه بزنید';

  @override
  String get settingsLyricsAutoTranslate => 'ترجمه اشعار به صورت خودکار';

  @override
  String get settingsLyricsAutoTranslateSubtitle =>
      'ترجمه‌های موجود را بر اساس عنوان آهنگ و هنرمند پیدا کنید: QQ Music، سپس NetEase، و در نهایت LRCLIB وقتی بازگشت مجدد روشن است. نتیجه کامل‌تر تنها در صورتی استفاده می‌شود که هر خطی را که قبلاً ترجمه شده نگه دارد. خط چینی از رابط پیروی می کند.';

  @override
  String get settingsLyricsExcludeInterface => 'از زبان رابط رد شوید';

  @override
  String get settingsLyricsExcluded => 'زبان های دیگر برای رد شدن';

  @override
  String get settingsLyricsExcludedHint =>
      'با کاما جدا شده: en، ja، zh-Hans (ساده شده)، zh-Hant (سنتی)؛ zh هر دو را مستثنی می کند. خالی بگذارید تا پاک شود.';

  @override
  String get settingsLyricsExcludedInvalid =>
      'کدهای زبان را وارد کنید، به عنوان مثال en، ja، zh-Hans، zh-Hant';

  @override
  String get settingsCanvas => 'بوم Spotify';

  @override
  String get settingsCanvasSubtitle =>
      'نمایش آثار هنری حلقه‌ای رسمی در حین پخش. هنگامی که در دسترس نیست یا زمانی که حرکت کاهش یافته فعال است از آثار هنری ثابت استفاده کنید.';

  @override
  String get settingsAppleMusicArtist => 'ویدیوهای هنرمند Apple Music';

  @override
  String get settingsAppleMusicArtistSubtitle =>
      'در صورت موجود بودن، ویدیوهای هنرمند Apple Music را پخش کنید. در غیر این صورت عکس هنرمند Spotify اصلی را نگه دارید. نام هنرمند را به اپل ارسال می کند.';

  @override
  String get lyricsTranslationUnavailable => 'ترجمه به این زبان وجود ندارد';

  @override
  String get settingsLanguageJa => '日本語';

  @override
  String get homeRefresh => 'خانه را تازه کنید';

  @override
  String get homeRefreshFailed =>
      'بازخوانی نشد. اتصال خود را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get loginTitle => 'وارد Spotify شوید';

  @override
  String get loginSubtitle =>
      'یک بار در صفحه رسمی Spotify وارد شوید.\nمراحل باقیمانده مجوز به طور خودکار به پایان می رسد.';

  @override
  String get loginTermsNotice =>
      'ورود به سیستم به عنوان یک مشتری رسمی با شرایط خدمات Spotify مطابقت ندارد. استفاده از یک حساب ثانویه را در نظر بگیرید.';

  @override
  String get loginPasswordPrivate => 'میلاد موزیک به رمز عبور شما دسترسی ندارد';

  @override
  String get loginOfficialPage => 'با استفاده از صفحه رسمی Spotify وارد شوید';

  @override
  String get loginRemoteDevices =>
      'پس از ورود به سیستم، سایر دستگاه های Spotify خود را کنترل کنید';

  @override
  String loginSignedInAs(String name) {
    return 'با نام$nameوارد سیستم شده‌اید';
  }

  @override
  String get loginPlaybackReady => 'پخش کامل آهنگ آماده است';

  @override
  String get loginBack => 'برگشت';

  @override
  String get loginFailed => 'ورود ناموفق بود';

  @override
  String get webLoginTitle => 'پخش کامل آهنگ: ورود به وب';

  @override
  String get webLoginCardTitle => 'پخش کامل آهنگ (ورود به وب)';

  @override
  String get webLoginReady => 'آماده برای پخش کامل تراک ها';

  @override
  String get webLoginRequired =>
      'برای فعال کردن پخش کامل آهنگ، یک بار وارد شوید';

  @override
  String get webLoginConsentHint =>
      'اگر صفحه درخواست تأیید کرد، برای تکمیل مجوز، Agree را انتخاب کنید. سایر مراحل به صورت خودکار انجام شده است.';

  @override
  String get webLoginPreparing => 'در حال آماده سازی اعتبار بازپخش…';

  @override
  String get webLoginAuthorizing => 'تکمیل مجوز حساب…';

  @override
  String get webLoginFinishing => 'در حال اتمام ورود…';

  @override
  String get webLoginBackgroundHint =>
      'شما وارد سیستم شده اید. مراحل باقی مانده به طور خودکار به پایان می رسد.';

  @override
  String get webLoginSocialHint =>
      'با Google یا اپل ثبت نام کرده اید؟ با ایمیل و رمز عبور خود در اینجا وارد شوید. اگر رمز عبور ندارید، رمز عبور را در وب سایت Spotify با \"رمز عبور فراموش کرده ام\" تنظیم کنید.';

  @override
  String webLoginOldWebViewHint(Object version) {
    return 'سیستم WebView قدیمی است (Chrome$version)، بنابراین صفحات ورود به سیستم از اپل و سایر ارائه دهندگان ممکن است کار نکنند. ابتدا یک رمز عبور Spotify در مرورگر خود تنظیم کنید (اگر ایمیل خود را با اپل مخفی کرده اید، از آدرسی که اپل ایجاد کرده است استفاده کنید)، سپس با ایمیل و رمز عبور خود در اینجا وارد شوید. یا «Android System WebView» را در فروشگاه برنامه خود به‌روزرسانی کنید و دوباره امتحان کنید.';
  }

  @override
  String get webLoginSetPassword => 'رمز عبور را تنظیم کنید';

  @override
  String get manualLoginEntry => 'ورود به سیستم دستی';

  @override
  String get manualLoginTitle => 'ورود به سیستم دستی';

  @override
  String get manualLoginIntro =>
      'اگر صفحه ورود به سیستم بارگیری نمی‌شود یا گیر می‌کند (به عنوان مثال، یک واحد مرکزی خودرو با WebView قدیمی)، در مرورگری که کار می‌کند به open.spotify.com وارد شوید، سپس کوکی با نام sp_dc را اینجا کپی کنید. مرورگر روی رایانه یا تلفن هر دو کار می کنند.';

  @override
  String get manualLoginSteps =>
      'Chrome / Edge در رایانه: پس از ورود به open.spotify.com، F12 را فشار دهید، Application → Cookies → https://open.spotify.com را باز کنید، sp_dc را پیدا کنید و مقدار آن را کپی کنید. همچنین می توانید کل رشته کوکی را بچسبانید و sp_dc انتخاب می شود.';

  @override
  String get manualLoginWarning =>
      'sp_dc جلسه ورود به سیستم شما است. آن را فقط در اینجا بچسبانید و هرگز آن را برای کسی ارسال نکنید. خروج از سیستم در آن مرورگر ممکن است آن را باطل کند.';

  @override
  String get manualLoginSpDcLabel => 'sp_dc';

  @override
  String get manualLoginSpDcHint =>
      'مقدار sp_dc یا کل رشته کوکی را جایگذاری کنید';

  @override
  String get manualLoginUaLabel => 'User-Agent (اختیاری)';

  @override
  String get manualLoginUaHint =>
      'navigator.userAgent را در کنسول آن مرورگر اجرا کنید و نتیجه را کپی کنید. برای استفاده از داخلی خالی بگذارید';

  @override
  String get manualLoginSubmit => 'وارد شوید';

  @override
  String get manualLoginInvalidSpDc =>
      'sp_dc معتبری پیدا نشد. لطفاً آنچه را که چسبانده اید بررسی کنید.';

  @override
  String get manualLoginInvalidUa => 'User-Agent باید یک خط از متن ASCII باشد';

  @override
  String get manualLoginRejected =>
      'Spotify این sp_dc را رد کرد. ممکن است منقضی شده باشد یا از سیستم خارج شده باشد. لطفا دوباره آن را از مرورگر کپی کنید.';

  @override
  String manualLoginFailed(Object detail) {
    return 'ورود به سیستم تمام نشد:$detail';
  }

  @override
  String get webLoginPopupTitle => 'وارد شوید';

  @override
  String get loginBrowserFallback =>
      'مرورگر باز نشد لینک ورود کپی شد. آن را در مرورگر خود قرار دهید.';

  @override
  String get loginBrowserTitle => 'با مرورگر خود وارد سیستم شوید';

  @override
  String get loginBrowserSubtitle =>
      'پس از ورود به سیستم و تأیید دسترسی، این صفحه به طور خودکار ادامه خواهد یافت.';

  @override
  String get loginReopen => 'دوباره باز کنید';

  @override
  String get loginLinkCopied => 'لینک ورود کپی شد';

  @override
  String get loginCopyLink => 'لینک را کپی کنید';

  @override
  String get updatesTitle => 'به روز رسانی نرم افزار';

  @override
  String get updatesChannel => 'به روز رسانی کانال';

  @override
  String get updatesChannelHint =>
      'شما فقط به یک شماره ساخت بالاتر حرکت می کنید. تعویض کانال هرگز تنزل نمی یابد.';

  @override
  String get updatesChannelRelease => 'انتشار (پایدار)';

  @override
  String get updatesChannelBeta => 'بتا';

  @override
  String get updatesChannelSelfTest => 'خودآزمایی (فقط توسعه دهندگان)';

  @override
  String get updatesSelfTestWarningTitle => 'به ساخت‌های خودآزمایی تغییر دهید؟';

  @override
  String get updatesSelfTestWarning =>
      'ساخت‌های خودآزمایی به‌طور خودکار برای هر commit تولید می‌شوند و کاملاً تأیید نشده‌اند. آنها ممکن است شروع به کار نکنند، داده ها را از دست بدهند یا تنظیمات را خراب کنند، بنابراین روزانه از آنها استفاده نکنید. نسخه‌ها فقط به جلو حرکت می‌کنند: پس از نصب یکی، تا زمانی که نسخه‌ای با شماره ساخت بالاتر منتشر نشود، نمی‌توانید به نسخه‌ای بازگردید.';

  @override
  String get updatesSelfTestConfirm =>
      'من یک توسعه دهنده هستم، به هر حال تغییر دهید';

  @override
  String updatesBuild(Object build) {
    return 'ساخت$build';
  }

  @override
  String get updatesMode => 'اولویت را به روز کنید';

  @override
  String get updatesManual => 'به روز رسانی دستی';

  @override
  String get updatesAutomatic => 'دانلود به صورت خودکار';

  @override
  String get updatesDisabled => 'بررسی نکنید';

  @override
  String get updatesHint =>
      'نسخه های جدید را به صورت خودکار بررسی کنید. حالت خودکار در پس‌زمینه دانلود می‌شود و منتظر می‌ماند تا تأیید شما نصب شود، بدون وقفه در پخش.';

  @override
  String get updatesCheck => 'به روز رسانی را بررسی کنید';

  @override
  String get updatesChecking => 'در حال بررسی به‌روزرسانی‌ها…';

  @override
  String get updatesCurrent => 'نسخه فعلی';

  @override
  String get updatesUpToDate => 'شما به روز هستید';

  @override
  String get updatesAvailable => 'نسخه جدید موجود است';

  @override
  String get updatesNotes => 'یادداشت های انتشار';

  @override
  String get updatesNoNotes => 'هیچ یادداشت انتشار ارائه نشد.';

  @override
  String get updatesDownload => 'دانلود آپدیت';

  @override
  String get updatesDownloading => 'در حال دانلود و تایید…';

  @override
  String get updatesReady => 'به روز رسانی آماده است';

  @override
  String get updatesReadyHint =>
      'به روز رسانی دانلود و تأیید شده است. نصب برنامه را می بندد. همچنین می توانید بعداً در تنظیمات ادامه دهید.';

  @override
  String get updatesAndroidHint =>
      'APK دانلود و تأیید شده است. تأیید کنید تا نصب کننده سیستم باز شود.';

  @override
  String get updatesInstall => 'راه اندازی مجدد و نصب کنید';

  @override
  String get updatesInstallApk => 'APK را نصب کنید';

  @override
  String get updatesInstalling => 'در حال آماده سازی نصب…';

  @override
  String get updatesSkip => 'از این نسخه بگذرید';

  @override
  String get updatesLater => 'بعدا';

  @override
  String get updatesPage => 'به روز رسانی دستی · صفحه انتشار';

  @override
  String get updatesFailed =>
      'به روز رسانی انجام نشد. دوباره امتحان کنید یا از صفحه انتشار دیدن کنید.';

  @override
  String get updatesPermission =>
      'به میلاد موزیک اجازه دهید برنامه‌های ناشناخته را نصب کند، سپس برگردید و دوباره روی «Install APK» ضربه بزنید.';

  @override
  String get updatesUnsupported =>
      'نصب درون برنامه ای در این پلتفرم در دسترس نیست. از صفحه انتشار برای به روز رسانی دستی استفاده کنید.';

  @override
  String get updatesDetails => 'مشاهده به روز رسانی';

  @override
  String get webLoginRegionChecking => 'در حال بررسی منطقه شبکه…';

  @override
  String get webLoginRegionCheckingHint =>
      'تأیید محل خروج شبکه شما قبل از بارگیری صفحه ورود، بنابراین ورود در یک منطقه پشتیبانی نشده با شکست مواجه نمی شود.';

  @override
  String get webLoginRegionBlockedTitle =>
      'شبکه شما در سرزمین اصلی چین خارج می شود';

  @override
  String get webLoginRegionBlockedBody =>
      'Spotify در سرزمین اصلی چین در دسترس نیست، بنابراین ورود به سیستم احتمالا با شکست مواجه می شود یا محدود می شود. یک پروکسی را روشن کنید، به یک گره خارج از کشور بروید، سپس دوباره بررسی کنید.';

  @override
  String get webLoginRegionRecheck => 'دوباره چک کنید';

  @override
  String get webLoginRegionForceSkip => 'به هر حال رد شوید';

  @override
  String get webLoginRegionSkipThisRun =>
      'تا راه اندازی بعدی از بررسی ها رد شوید';

  @override
  String get settingsAnimDebugSection => 'اشکال زدایی انیمیشن (موقت)';

  @override
  String get settingsAnimDebugFooter =>
      'فقط برای این اجرا اعمال می شود و با راه اندازی مجدد بازنشانی می شود. از آن برای پیدا کردن فریم هایی که می افتند استفاده کنید: موارد را یکی یکی خاموش کنید و ببینید کدام یک آن را صاف می کند.';

  @override
  String get settingsAnimDebugResetAll => 'بازیابی همه';

  @override
  String get settingsAnimDebugAllMotion =>
      'تمام انیمیشن های انتقالی را خاموش کنید';

  @override
  String get settingsAnimDebugAllMotionSubtitle =>
      'همانند سیستم \"حذف انیمیشن ها\": انتقال رابط کاربری و جریان پس زمینه متوقف می شود';

  @override
  String get settingsAnimDebugLyricsLine =>
      'انیمیشن فوکوس خط شعر را خاموش کنید';

  @override
  String get settingsAnimDebugLyricsLineSubtitle =>
      'تغییرات مقیاس، تاری و کدورت به‌جای کاهش، فوراً تغییر می‌کنند';

  @override
  String get settingsAnimDebugLyricsScroll =>
      'پیمایش تغییر خط شعر را خاموش کنید';

  @override
  String get settingsAnimDebugLyricsScrollSubtitle =>
      'هنگامی که خط تغییر می کند، لیست مستقیماً به موقعیت خود می پرد، بدون انتقال حرکت';

  @override
  String get settingsAnimDebugLyricsMask =>
      'lyric edge fade mask را خاموش کنید';

  @override
  String get settingsAnimDebugLyricsMaskSubtitle =>
      'ماسک تمام صفحه خارج از صفحه را که برای محو کردن لبه های بالا و پایین استفاده می شود حذف می کند';

  @override
  String get settingsAnimDebugGlass => 'تاری پس زمینه شیشه را خاموش کنید';

  @override
  String get settingsAnimDebugGlassSubtitle =>
      'کارت‌ها و دکمه‌های شیشه‌ای از محو کردن آنچه در پشت آن‌ها است در هر فریم خودداری می‌کنند';

  @override
  String get settingsAnimDebugBackground => 'پس‌زمینه روان را خاموش کنید';

  @override
  String get settingsAnimDebugBackgroundSubtitle =>
      'پس زمینه اشعار روی یک قاب ثابت می ماند';

  @override
  String get settingsExternalLyricsSection => 'اشعار ماشین و نوار وضعیت';

  @override
  String get settingsBluetoothLyrics => 'متن ترانه Bluetooth';

  @override
  String get settingsBluetoothLyricsSubtitle =>
      'در حالی که یک دستگاه صوتی Bluetooth متصل است، عنوان رسانه خط ترانه جاری و نمایش هنرمند/آلبوم \"Song - Artist\" را نشان می دهد، بنابراین نمایشگرهای ماشین متن ترانه ها را خط به خط نشان می دهد.';

  @override
  String get bluetoothLyricsOff => 'خاموش';

  @override
  String get bluetoothLyricsCar => 'دستگاه های خودرو';

  @override
  String get bluetoothLyricsAll => 'همه دستگاه ها';

  @override
  String get settingsBluetoothLyricsTranslation => 'شامل ترجمه';

  @override
  String get settingsBluetoothLyricsTranslationSubtitle =>
      'هنگامی که ترجمه وجود دارد، عنوان \"اصلی / ترجمه\" را نشان می دهد.';

  @override
  String get settingsBluetoothPermission => 'تشخیص دستگاه Bluetooth مجاز است';

  @override
  String get settingsBluetoothPermissionSubtitle =>
      'شناسایی دستگاه‌های خودرو به مجوز «دستگاه‌های نزدیک» نیاز دارد';

  @override
  String get settingsBluetoothPermissionGrant => 'اجازه دهید';

  @override
  String get settingsBluetoothDevices => 'دستگاه های متصل Bluetooth';

  @override
  String get settingsBluetoothDevicesEmpty => 'دستگاه صوتی Bluetooth متصل نیست';

  @override
  String get bluetoothDeviceUnnamed => 'دستگاه بی نام';

  @override
  String get bluetoothDeviceCar =>
      'به عنوان یک دستگاه خودرو شناخته شده است. اشعار به طور خودکار نشان داده می شود';

  @override
  String get bluetoothDeviceAll =>
      'متن ترانه به طور خودکار در حالت همه دستگاه ها نشان داده می شود';

  @override
  String get bluetoothDeviceManual => 'همچنین اشعار را در این دستگاه نشان دهید';

  @override
  String get settingsFlymeLyrics => 'اشعار نوار وضعیت Flyme';

  @override
  String get settingsFlymeLyricsSubtitle =>
      'هنگام پخش، خط متن فعلی را در نوار وضعیت Meizu Flyme نشان دهید';

  @override
  String get audioOutputTitle => 'خروجی صدا در این دستگاه';

  @override
  String get audioOutputSystemDefault => 'پیش فرض سیستم';

  @override
  String get audioOutputSelected => 'بازی اینجا';

  @override
  String get audioOutputSystemSwitcher => 'دستگاه خروجی را انتخاب کنید';

  @override
  String get audioOutputSystemSwitcherSubtitle =>
      'پانل خروجی سیستم را باز کنید: بلندگوی تلفن، Bluetooth، هدفون سیمی';

  @override
  String get audioOutputSystemUnavailable => 'این سیستم سوئیچر خروجی ندارد';

  @override
  String get audioOutputWebViewNote =>
      'پخش از طریق موتور مرورگر؛ سوئیچینگ هنوز با استفاده از پیش‌فرض سیستم پشتیبانی نمی‌شود';

  @override
  String playbackEngineCurrent(Object engine) {
    return 'موتور پخش:$engine';
  }

  @override
  String get playbackEngineLocal => 'بازیکن محلی';

  @override
  String get playbackEngineWebView => 'WebView (موتور مرورگر)';

  @override
  String get playbackEngineAndroid => 'Android بومی';

  @override
  String get backupTitle => 'پشتیبان گیری از لیست پخش';

  @override
  String get backupFooter =>
      'آهنگ‌ها و لیست‌های پخش مورد علاقه هر حساب را مرور کنید و هر انتخابی را به این حساب وارد کنید.';

  @override
  String get backupUnsyncedTitle =>
      'لیست های پخش محلی را با Spotify همگام سازی کنید';

  @override
  String backupUnsyncedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count پلی‌لیست فقط روی این دستگاه هستند و هنوز در کتابخانه حسابت نیستند',
      one: '1 پلی‌لیست فقط روی این دستگاه است و هنوز در کتابخانه حسابت نیست',
    );
    return '$_temp0';
  }

  @override
  String get backupEnable => 'پشتیبان‌گیری از فهرست پخش را فعال کنید';

  @override
  String get backupEnableSubtitle =>
      'از حساب این دستگاه یا سایر حساب‌ها از طریق WebView جداگانه پشتیبان‌گیری کنید';

  @override
  String get backupAutoCurrent => 'پشتیبان‌گیری خودکار از این حساب';

  @override
  String get backupAutoCurrentSubtitle =>
      'به جای اینکه منتظر نسخه پشتیبان برنامه ریزی شده بعدی باشید، فوراً تغییرات را ذخیره کنید';

  @override
  String get backupInterval => 'فرکانس پشتیبان گیری';

  @override
  String get backupIntervalSubtitle =>
      'حداقل 20 دقیقه، برای جلوگیری از محدودیت نرخ سرور';

  @override
  String backupIntervalMinutes(int minutes) {
    return '$minutesدقیقه';
  }

  @override
  String backupIntervalHours(int hours) {
    return '${hours}h';
  }

  @override
  String backupIntervalDays(int days) {
    return '$daysد';
  }

  @override
  String get backupAddAccount => 'یک حساب برای همگام سازی اضافه کنید';

  @override
  String get backupAddAccountSubtitle =>
      'برای خواندن لیست های پخش ذخیره شده آن، در یک WebView جداگانه وارد open.spotify.com شوید';

  @override
  String get backupSyncToAccount =>
      'لیست‌های پخش پشتیبان‌گیری‌شده را با این حساب همگام‌سازی کنید';

  @override
  String get backupSyncToAccountSubtitle =>
      'آهنگ‌های دوست‌داشتنی را از حساب‌های تأییدشده در این یکی ادغام کنید و فهرست‌های پخش آن‌ها را همگام‌سازی کنید';

  @override
  String get backupNow => 'اکنون از همه حساب ها نسخه پشتیبان تهیه کنید';

  @override
  String get backupNowSubtitle =>
      'آخرین موارد ذخیره شده را از هر حساب دریافت کنید و آنها را به صورت محلی ذخیره کنید';

  @override
  String backupAccountAdded(String title, String liked, String playlists) {
    return 'پشتیبان‌گیری از \"$title\" ($liked,$playlists)';
  }

  @override
  String backupAccountAddFailed(String error) {
    return 'نمی‌توان حساب پشتیبان را اضافه کرد:$error';
  }

  @override
  String backupSynced(String playlists, String liked) {
    return 'همگام سازی$playlistsو ادغام$liked';
  }

  @override
  String backupImporting(String playlists) {
    return 'در حال وارد کردن$playlistsدر پس‌زمینه…';
  }

  @override
  String backupImported(String playlists, String liked) {
    return '$playlistsوارد شد و$likedادغام شد';
  }

  @override
  String get backupSavedAll => 'لیست های پخش ذخیره شده از همه حساب ها';

  @override
  String backupSelectedHeader(int selected, int total) {
    return 'لیست‌های پخش ذخیره شده ($selectedاز$totalانتخاب شد)';
  }

  @override
  String backupImportSelected(int count) {
    return 'وارد کردن انتخاب شد ($count)';
  }

  @override
  String get backupBadgePrevious => 'قبلا وارد شده اید';

  @override
  String get backupBadgeExternal => 'حساب پشتیبان خارجی';

  @override
  String backupAccountTitle(String title, String badge) {
    return '$title($badge)';
  }

  @override
  String backupAccountSubtitle(String liked, String playlists) {
    return '$liked·$playlistsذخیره شد';
  }

  @override
  String get backupIncludeInSync => 'در همگام سازی قرار دهید';

  @override
  String get backupRemoveAccount => 'این حساب پشتیبان را حذف کنید';

  @override
  String get backupExitMultiSelect => 'از چند انتخاب خارج شوید';

  @override
  String get backupPickTracksImport =>
      'آهنگ هایی را برای وارد کردن انتخاب کنید';

  @override
  String get backupPickTracks => 'آهنگ هایی را برای ذخیره انتخاب کنید';

  @override
  String backupDialogImportTitle(String name) {
    return 'انتخاب آهنگ برای وارد کردن ·$name';
  }

  @override
  String backupDialogPickTitle(String name) {
    return 'انتخاب آهنگ برای ذخیره ·$name';
  }

  @override
  String get backupDeselectAll => 'همه را لغو انتخاب کنید';

  @override
  String backupSelectedCount(int selected, int total) {
    return '$selectedاز$totalانتخاب شد';
  }

  @override
  String backupImportedAsPlaylist(String songs, String name) {
    return '$songsبه عنوان لیست پخش \"$name\" وارد شد';
  }

  @override
  String backupImportAsPlaylist(int count) {
    return 'وارد کردن به عنوان لیست پخش ($count)';
  }

  @override
  String get backupImportAsPlaylistShort => 'وارد کردن به عنوان لیست پخش';

  @override
  String backupLikedMerged(String songs, int added) {
    return 'ادغام$songsدر آهنگ های پسندیده ($addedجدید)';
  }

  @override
  String backupLikedSaved(String songs, int added) {
    return 'ذخیره شده$songs($addedجدید)';
  }

  @override
  String backupMergeLiked(int count) {
    return 'ادغام به آهنگ های پسندیده ($count)';
  }

  @override
  String get backupMergeLikedShort => 'ادغام به آهنگ های پسندیده';

  @override
  String backupSaveSelected(int count) {
    return 'ذخیره انتخاب شده ($count)';
  }

  @override
  String get backupLoginTitle =>
      'برای تهیه نسخه پشتیبان به حساب Spotify وارد شوید';

  @override
  String get playlistSyncTitle => 'لیست های پخش را با Spotify همگام سازی کنید';

  @override
  String get playlistSyncIntro =>
      'در نسخه‌های قدیمی‌تر، فهرست‌های پخشی که از یک نسخه پشتیبان ذخیره، ایجاد یا وارد کرده‌اید در این دستگاه باقی می‌مانند، بنابراین برنامه رسمی و پخش‌کننده وب نمی‌توانند آن‌ها را ببینند. لیست های پخش انتخابی در حساب شما نوشته می شود: لیست های پخش افراد دیگر به کتابخانه شما اضافه می شود و لیست های پخش شما با همان نام دوباره ایجاد می شوند.';

  @override
  String playlistSyncDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'انجام شد: $count پلی‌لیست با حسابت همگام شد.',
      one: 'انجام شد: 1 پلی‌لیست با حسابت همگام شد.',
    );
    return '$_temp0';
  }

  @override
  String playlistSyncPartial(int done, int failed) {
    return 'انجام شد:$doneهمگام شد،$failedناموفق بود. می توانید موارد شکست خورده را دوباره امتحان کنید.';
  }

  @override
  String get playlistSyncAllDone =>
      'همه فهرست‌های پخش از قبل با Spotify همگام‌سازی شده‌اند.';

  @override
  String get playlistSyncRunning =>
      'در حال همگام سازی - لطفاً این صفحه را باز نگه دارید…';

  @override
  String playlistSyncSelected(int count) {
    return '$countانتخاب شد';
  }

  @override
  String get playlistSyncStart => 'شروع همگام سازی';

  @override
  String playlistSyncCreate(String songs) {
    return 'در حساب خود ایجاد کنید ($songs)';
  }

  @override
  String get playlistSyncAdd => 'به کتابخانه اضافه کنید';

  @override
  String get playlistSyncStateRunning => 'در حال همگام سازی…';

  @override
  String get playlistSyncStateDone => 'همگام سازی شد';

  @override
  String playlistSyncStateFailed(String error) {
    return 'ناموفق:$error';
  }

  @override
  String playlistSyncPromptTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلی‌لیست با Spotify همگام نشده',
      one: '1 پلی‌لیست با Spotify همگام نشده',
    );
    return '$_temp0';
  }

  @override
  String get playlistSyncPromptBody =>
      'در نسخه‌های قدیمی‌تر، فهرست‌های پخشی که از یک نسخه پشتیبان ذخیره، ایجاد یا وارد کرده‌اید در این دستگاه باقی می‌مانند، بنابراین برنامه رسمی و پخش‌کننده وب نمی‌توانند آن‌ها را ببینند. اکنون ذخیره و حذف با حساب شما همگام می شود و اکنون می توانید لیست های پخش باقی مانده را همگام سازی کنید.\n\nهمچنین می‌توانید این مورد را بعداً در تنظیمات → ذخیره‌سازی و پشتیبان‌گیری → پشتیبان‌گیری از فهرست پخش پیدا کنید.';

  @override
  String get playlistSyncPromptLater => 'الان نه';

  @override
  String get playlistSyncPromptGo => 'اکنون همگام سازی کنید';

  @override
  String get playerCanvasPlay => 'بوم بازی کنید';

  @override
  String get playerCanvasStop => 'بوم را متوقف کنید';

  @override
  String playlistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلی‌لیست',
      one: '1 پلی‌لیست',
    );
    return '$_temp0';
  }

  @override
  String likedSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آهنگ پسندیده',
      one: '1 آهنگ پسندیده',
    );
    return '$_temp0';
  }

  @override
  String get authErrorSessionInvalidated =>
      'ورود شما دیگر معتبر نیست. لطفا دوباره وارد شوید.';

  @override
  String get authErrorSessionExpired =>
      'ورود شما منقضی شده است. لطفا دوباره وارد شوید.';

  @override
  String get authErrorNetwork =>
      'نمی توان به Spotify رسید. شبکه یا پروکسی خود را بررسی کنید.';

  @override
  String authErrorFailed(String detail) {
    return 'ورود ناموفق بود:$detail';
  }

  @override
  String webLoginSaveSessionFailed(String detail) {
    return 'جلسه وب ذخیره نشد:$detail';
  }

  @override
  String get webLoginSessionRejected =>
      'Spotify این ورود را رد کرد (HTTP 401). دوباره امتحان کنید؛ اگر همچنان اتفاق بیفتد، خروج پراکسی یا VPN شما احتمالا مسدود شده است.';

  @override
  String webLoginTlsIntercepted(String detail) {
    return 'تأیید گواهی TLS انجام نشد، بنابراین Spotify قابل دسترسی نیست ($detail). اگر یک پروکسی یا نرم افزار امنیتی HTTPS را رهگیری می کند، یک گواهی عمومی به آن بدهید یا آن را خاموش کنید.';
  }

  @override
  String webLoginTokenPending(String detail) {
    return 'هنوز نمی توان رمز وب را دریافت کرد ($detail). در حال تلاش مجدد به صورت خودکار.';
  }

  @override
  String get webLoginPreparationFailed =>
      'کوکی های WebView پاک نشد. لطفا دوباره امتحان کنید.';

  @override
  String get radioFailed =>
      'رادیو آهنگ راه اندازی نشد. بعداً دوباره امتحان کنید.';

  @override
  String startupFailed(String stage) {
    return 'راه اندازی ناموفق بود:$stage';
  }

  @override
  String startupTimeout(String stage) {
    return '$stageخیلی طول می کشد. برنامه به تلاش خود ادامه می دهد و پس از اتمام خود به خود باز می شود.';
  }

  @override
  String get startupCopyHint =>
      'عیب‌یابی را کپی کنید و گزارش دهید، سپس برنامه را ببندید و دوباره باز کنید.';

  @override
  String get startupCopyDiagnostics => 'کپی تشخیص';

  @override
  String get startupRestart => 'راه اندازی مجدد';

  @override
  String get startupRestartHint =>
      'روی Restart ضربه بزنید تا دوباره امتحان کنید. اگر باز هم ناموفق بود، عیب‌یابی را کپی کنید و گزارش دهید.';

  @override
  String get hyperGlassPresetLarge => 'کارت بزرگ';

  @override
  String get hyperGlassPresetPurple => 'رنگ بنفش';

  @override
  String get hyperGlassPresetBlue => 'رنگ آبی';

  @override
  String get hyperGlassPresetBionic => 'شیشه بیونیک';

  @override
  String hyperGlassPreviewHint(String name) {
    return '$name· فشار دهید و نگه دارید تا برجسته شدن شکست را احساس کنید';
  }

  @override
  String get libraryErrorNotSignedIn =>
      'وارد نشده اید، بنابراین هیچ چیز نمی تواند با حساب Spotify شما همگام شود.';

  @override
  String libraryErrorRead(String detail) {
    return 'نمی توان کتابخانه شما را خواند:$detail';
  }

  @override
  String libraryErrorWrite(String detail) {
    return 'همگام سازی انجام نشد:$detail';
  }

  @override
  String libraryErrorBadResponse(String detail) {
    return 'Spotify داده های غیرمنتظره را برگرداند:$detail';
  }

  @override
  String libraryErrorPartial(String detail) {
    return 'لیست پخش ایجاد شد، اما افزودن آهنگ های آن ناموفق بود:$detail';
  }

  @override
  String libraryErrorSaveToLibrary(String detail) {
    return 'افزودن به کتابخانه شما انجام نشد:$detail';
  }

  @override
  String libraryErrorCreatePlaylist(String detail) {
    return 'ایجاد لیست پخش ناموفق بود:$detail';
  }

  @override
  String libraryErrorAddNewToLibrary(String detail) {
    return 'لیست پخش ایجاد شد، اما افزودن آن به کتابخانه شما انجام نشد:$detail';
  }

  @override
  String backupFailed(String detail) {
    return 'پشتیبان گیری انجام نشد:$detail';
  }

  @override
  String backupAccountFailed(String title, String detail) {
    return '\"$title\" پشتیبان‌گیری نشد:$detail';
  }

  @override
  String get creditsFailed => 'اعتبار بارگیری نشد. لطفا دوباره امتحان کنید.';

  @override
  String get lyricsShowTranslation => 'ترجمه';

  @override
  String get lyricsShowPronunciation => 'تلفظ';

  @override
  String get lyricsOptions => 'گزینه های متن ترانه';

  @override
  String get lyricsSource => 'منبع متن ترانه';

  @override
  String get lyricsSourceAuto => 'خودکار';

  @override
  String get lyricsSourceAutoSubtitle => 'از اولویت در تنظیمات پیروی می کند';

  @override
  String get lyricsSourceSyllable => 'همگام سازی با کلمه';

  @override
  String get lyricsSourceLine => 'همگام سازی خط';

  @override
  String get lyricsSourceUnsynced => 'همگام نشده است';

  @override
  String get lyricsSourceNone => 'هیچ متنی برای این آهنگ وجود ندارد';

  @override
  String get lyricsSourceFailed => 'بررسی نشد';

  @override
  String get lyricsSourceInUse => 'در حال استفاده';

  @override
  String get lyricsRichFeatureTitle => 'اشعار غنی و مترقی Apple Music';

  @override
  String get lyricsRichFeatureSubtitle =>
      'انتخاب کردن در رفت و برگشت هجای پیشرونده، بلند کردن فنری، تراز دوئت، آواز پس زمینه، و اشعار غنی چند منبع. برای اشعار کلاسیک خاموش کنید';

  @override
  String get lyricsKaraokeTitle => 'کارائوکه کلمه به کلمه و حرکت غنی';

  @override
  String get lyricsKaraokeSubtitle =>
      'جارو کردن هجای پردار، بلند کردن فنر، تراز دوئت و آواز پس‌زمینه را فعال کنید. برای نمایش خط به خط خاموش کنید';

  @override
  String get lyricsParticlesTitle => 'ذرات کلمه به کلمه';

  @override
  String get lyricsParticlesSubtitle =>
      'ذرات حروف را در جایی که آهنگ در حال حاضر است تشکیل می دهند. فقط برای اشعار کلمه به کلمه';

  @override
  String get lyricsParticlesOff => 'خاموش';

  @override
  String get lyricsParticlesKind => 'نوعی ذره';

  @override
  String get lyricsParticlesSpecks => 'لکه ها';

  @override
  String get lyricsParticlesSnow => 'برف';

  @override
  String get lyricsParticlesStars => 'ستاره ها';

  @override
  String get lyricsParticlesPetals => 'گلبرگ';

  @override
  String get lyricsParticlesBubbles => 'حباب ها';

  @override
  String get lyricsParticlesEmbers => 'جرقه ها';

  @override
  String get lyricsParticlesSample => 'آن را بخوان';

  @override
  String get lyricsPreferRichTitle => 'اشعار غنی کلمه به کلمه را ترجیح دهید';

  @override
  String get lyricsPreferRichSubtitle =>
      'وقتی اولین منبع فقط اشعار همگام‌سازی شده دارد، AMLL، QQ Music، NetEase، و LRCLIB را برای زمان‌بندی هجا بررسی کنید و به‌طور یکپارچه ارتقا دهید.';

  @override
  String get lyricsAutoPronunciationTitle => 'نمایش تلفظ به صورت خودکار';

  @override
  String get lyricsAutoPronunciationSubtitle =>
      'در صورت موجود بودن روماجی یا پینیین را به صورت خودکار نمایش دهید و تلفظ گمشده را از QQ Music یا NetEase واکشی کنید';

  @override
  String get lyricsAmllMirrorTitle => 'آینه AMLL TTML URL';

  @override
  String get lyricsAmllMirrorHint =>
      'پیش‌فرض: آینه شخص ثالث amll-ttml-db.stevexmh.net، به GitHub برمی‌گردد';

  @override
  String get lyricsAmllMirrorSubtitle =>
      'وقتی خالی است، شناسه‌های آهنگ به آینه شخص ثالث amll-ttml-db.stevexmh.net ارسال می‌شوند (ذکر شده در مخزن AMLL README، دسترسی آسان‌تر از سرزمین اصلی چین) و در صورت عدم موفقیت، به مخزن GitHub بازمی‌گردند. یا یک پیشوند آینه ای دیگر یا یک الگوی URL با یک مکان نگهدار trackId وارد کنید';

  @override
  String get lyricsAmllMirrorInvalid =>
      'یک http:// یا https:// URL معتبر وارد کنید یا برای بازنشانی به حالت پیش فرض خالی بگذارید';

  @override
  String get lyricsAmllMirrorReset => 'به حالت پیش فرض بازنشانی کنید';

  @override
  String get settingsLyricsCacheTtl => 'حفظ حافظه پنهان اشعار هوشمند';

  @override
  String get settingsLyricsCacheTtlSubtitle =>
      'اشعار کش برای هر آهنگ به طور پیش فرض. آهنگ هایی که در این مدت پخش نشده اند را حذف کنید';

  @override
  String settingsLyricsCacheTtlSubtitleWithCount(int count) {
    return 'اشعار در حافظه پنهان برای هر آهنگ و هرس ورودی های پخش نشده ·$countذخیره شده در حافظه پنهان';
  }

  @override
  String settingsLyricsCacheTtlDays(int days) {
    return '$daysد';
  }

  @override
  String get settingsLyricsCacheTtlNever => 'هرگز';

  @override
  String settingsClearLyricsCacheCount(int count) {
    return 'آهنگ های ذخیره شده$count- اشعار پس از پاک کردن دوباره واکشی می شوند';
  }

  @override
  String get onboardingSkip => 'پرش کنید';

  @override
  String get onboardingNext => 'بعدی';

  @override
  String get onboardingBack => 'برگشت';

  @override
  String get onboardingStart => 'شروع کنید';

  @override
  String onboardingStepLabel(Object current, Object total) {
    return 'مرحله$currentاز$total';
  }

  @override
  String get onboardingAppearanceTitle => 'ظاهری را که دوست دارید انتخاب کنید';

  @override
  String get onboardingAppearanceBody =>
      'هر زمان خواستید می‌توانید تم، متریال و رنگ تاکیدی را در تنظیمات تغییر دهید. شیشه Soft-light یک شیشه مات به سبک HyperOS است و هنوز در مرحله بتا است.';

  @override
  String get onboardingConnectTitle => 'اتصال Spotify';

  @override
  String get onboardingConnectBody =>
      'وقتی روشن است، تلفن‌ها، رایانه‌ها و بلندگوهای شما در یک حساب می‌توانند میلاد موزیک را ببینند، به صورت دستی پخش کنند و یکدیگر را کنترل کنند.';

  @override
  String get onboardingConnectStatus => 'این دستگاه';

  @override
  String get onboardingConnectOnline =>
      'نمایش در لیست دستگاه در دستگاه های دیگر شما';

  @override
  String get onboardingConnectPending =>
      'با پیوستن به لیست دستگاه، لحظه ای صبر کنید';

  @override
  String get onboardingConnectOffline =>
      'در حال حاضر نمی توان به Spotify رسید. وقتی آنلاین شدید دوباره امتحان می‌کند';

  @override
  String get onboardingConnectSignedOut =>
      'پس از ورود به سیستم، این دستگاه در لیست دستگاه های دیگر دستگاه های شما نمایش داده می شود';

  @override
  String get onboardingConnectOff =>
      'خاموش دستگاه های دیگر شما نمی توانند این یکی را ببینند';

  @override
  String get onboardingPlaybackTitle => 'پخش';

  @override
  String get onboardingPlaybackBody =>
      'حالت تکرار را انتخاب کنید که میلاد موزیک با آن شروع می‌شود، و اینکه آیا آهنگ‌های مشابه با پایان یافتن فهرست همچنان پخش می‌شوند یا خیر.';

  @override
  String get onboardingLyricsTitle => 'متن ترانه';

  @override
  String get onboardingLyricsBody =>
      'اشعار غنی Apple Music برجسته سازی کلمه به کلمه و طرح بندی دوتایی را اضافه می کند. آنها به طور پیش فرض خاموش هستند و می توانید آنها را در اینجا روشن کنید. همچنین می توانید تراز، اندازه و ترتیب منبع اشعار را انتخاب کنید.';

  @override
  String get onboardingDeviceTitle => 'روی این دستگاه';

  @override
  String get onboardingDeviceBody =>
      'اینها فقط در این دستگاه موجود است. اگر به آنها نیاز ندارید، به جلو بروید.';

  @override
  String get onboardingDoneTitle => 'همه چیز آماده است';

  @override
  String get onboardingDoneBody =>
      'می توانید هر یک از این موارد را در تنظیمات تغییر دهید. برای مرور مجدد این راهنما، Settings، سپس Startup و سپس Getting Start را باز کنید.';

  @override
  String get settingsOnboarding => 'شروع کردن';

  @override
  String get settingsOnboardingSubtitle =>
      'دوباره راهنمای راه اندازی اولین بار را مرور کنید';

  @override
  String get superScreenTitle => 'متن آهنگ فوق العاده';

  @override
  String get superScreenIntro =>
      'متن ترانه تمام صفحه را پر می کند. تمام صفحه در رایانه، افقی روی تلفن.';

  @override
  String get superScreenOpen => 'اشعار فوق العاده را باز کنید';

  @override
  String get superScreenExit => 'اشعار فوق العاده را ببند';

  @override
  String get superScreenKeepOthers =>
      'اینجا را ببندید، نمایشگرهای دیگر را نگه دارید';

  @override
  String get superScreenAdjust => 'تنظیم کنید';

  @override
  String get superScreenRotate => 'گوشی خود را به پهلو بچرخانید';

  @override
  String get superScreenHelpExit =>
      'برای خروج، طولانی فشار دهید، یا دوبار به عقب فشار دهید';

  @override
  String get superScreenHelpExitRear => 'برای خروج طولانی فشار دهید';

  @override
  String get superScreenHelpExitDesktop =>
      'برای خروج، Esc را فشار دهید، راست کلیک یا طولانی فشار دهید';

  @override
  String get superScreenHelpPause => 'برای مکث دو ضربه سریع بزنید';

  @override
  String superScreenHelpPauseKeys(Object keys) {
    return 'برای مکث روی یا$keysدوبار کلیک کنید';
  }

  @override
  String get superScreenHelpSkip => 'برای بعدی به چپ، برای قبلی به راست بکشید';

  @override
  String superScreenHelpSkipKeys(Object keys) {
    return 'برای بعدی به چپ، برای قبلی به راست، یا از$keysبکشید';
  }

  @override
  String get superScreenHelpAgain =>
      'یک بار ضربه بزنید تا دوباره این را در گوشه ببینید';

  @override
  String get superScreenBackAgain => 'برای خروج دوباره به عقب فشار دهید';

  @override
  String get superScreenEnter => 'شروع کنید';

  @override
  String get superScreenGuideSkip => 'اینو دیگه نشون نده';

  @override
  String get superScreenReveal =>
      'کلمات را همانطور که خوانده می شوند نشان دهید';

  @override
  String get superScreenRevealSubtitle =>
      'کلماتی که هنوز خوانده نشده‌اند پنهان می‌مانند و سطر بعدی نیز پنهان می‌ماند. فقط برای اشعار کلمه به کلمه';

  @override
  String get superScreenShowGuide => 'قبل از باز کردن، کنترل ها را نشان دهید';

  @override
  String get superScreenOpenApp =>
      'چیزی در میلاد موزیک پخش کنید و متن ترانه اینجا نمایش داده می شود';

  @override
  String get superScreenMinimal => 'حداقل';

  @override
  String get superScreenMinimalSubtitle => 'فقط خط فعلی، همه چیز زیر پنهان است';

  @override
  String get superScreenShowPrevious => 'خط قبلی';

  @override
  String get superScreenShowNext => 'خط بعدی';

  @override
  String get superScreenShowTranslation => 'ترجمه';

  @override
  String get superScreenShowTranslationSubtitle =>
      'ابتدا «ترجمه‌های شعر انجمن» را در تنظیمات اشعار روشن کنید';

  @override
  String get superScreenShowCover => 'پوشش';

  @override
  String get superScreenShowTitle => 'عنوان و هنرمند';

  @override
  String get superScreenShowProgress => 'نوار پیشرفت';

  @override
  String get superScreenShowClock => 'ساعت';

  @override
  String get superScreenFontScale => 'اندازه متن';

  @override
  String get superScreenWeight => 'وزن متن';

  @override
  String get superScreenWeightRegular => 'منظم';

  @override
  String get superScreenWeightBold => 'پررنگ';

  @override
  String get superScreenAlign => 'تراز';

  @override
  String get superScreenAlignLeft => 'سمت چپ';

  @override
  String get superScreenAlignCenter => 'مرکز';

  @override
  String get superScreenAlignRight => 'درسته';

  @override
  String get superScreenTextColor => 'رنگ متن';

  @override
  String get superScreenTextColorWhite => 'سفید';

  @override
  String get superScreenTextColorCover => 'پوشش';

  @override
  String get superScreenTextColorAccent => 'لهجه';

  @override
  String get superScreenBackground => 'پس زمینه';

  @override
  String get superScreenBackgroundFlow => 'پوشش روان';

  @override
  String get superScreenBackgroundColor => 'رنگ جلد';

  @override
  String get superScreenBackgroundBlack => 'مشکی';

  @override
  String get superScreenDim => 'پس زمینه را تیره کنید';

  @override
  String get superScreenMargin => 'حاشیه';

  @override
  String get superScreenAnimation => 'تغییر خط';

  @override
  String get superScreenAnimationSlide => 'اسلاید';

  @override
  String get superScreenAnimationScale => 'بزرگنمایی ضربه بزنید؛';

  @override
  String get superScreenAnimationFade => 'محو شدن';

  @override
  String get superScreenAnimationNone => 'هیچ کدام';

  @override
  String get superScreenLead => 'زمان بندی اشعار';

  @override
  String get superScreenLeadSubtitle => 'مثبت زودتر است، منفی دیرتر است';

  @override
  String get superScreenDisplays => 'نمایشگرهای دیگر';

  @override
  String get superScreenDisplaysSubtitle =>
      'یکی را روشن کنید تا اشعار نیز در آنجا نمایش داده شود';

  @override
  String get superScreenNoDisplays => 'نمایشگر دیگری پیدا نشد';

  @override
  String superScreenDisplayNumber(Object number) {
    return 'نمایشگر$number';
  }

  @override
  String get superScreenDisplayRear => 'نمایشگر عقب';

  @override
  String get superScreenDisplayRefused => 'سیستم اجازه این نمایش را نداد';

  @override
  String get superScreenRearInset => 'حاشیه سمت چپ نمایشگر عقب';

  @override
  String get superScreenRearInsetSubtitle => 'از دوربین ها دور می ماند';

  @override
  String get superScreenRearNote =>
      'قبل از قفل کردن گوشی، صفحه نمایش عقب را روشن کنید. اگر سیستم ساعت خود را به عقب بازگرداند، باز کردن میلاد موزیک دوباره متن را نشان می دهد.';

  @override
  String get superScreenReset => 'به حالت پیش فرض بازنشانی کنید';

  @override
  String get superScreenStop => 'اشعار فوق العاده را ببند';

  @override
  String superScreenOnDisplay(Object name) {
    return 'اشعار فوق العاده در$nameهستند';
  }

  @override
  String get superScreenNewDisplayTitle =>
      'اشعار فوق العاده در صفحه نمایش جدید شروع شود؟';

  @override
  String superScreenNewDisplayBody(Object name) {
    return '$nameبه تازگی وصل شد. اشعار آن نمایش را پر می کند، و این یکی برای کارهای دیگر رایگان می ماند.';
  }

  @override
  String get superScreenNewDisplayStart => 'شروع کنید';

  @override
  String get superScreenNewDisplayNever => 'دیگه نپرس';

  @override
  String get superScreenAskNewDisplay => 'وقتی نمایشگر متصل است، سؤال کنید';

  @override
  String get superScreenAskNewDisplaySubtitle =>
      'پیشنهاد می کند که اشعار فوق العاده را در آن نمایشگر شروع کنید';

  @override
  String get superScreenDisplaysDesktop =>
      'اشعار فقط روی نمایشگرهایی که در حال حاضر و دفعه بعد روشن هستند نشان داده می شود و این یکی برای کارهای دیگر رایگان می ماند. با Esc، کلیک راست یا فشار طولانی در آنجا، یا با دکمه تلویزیون در اینجا بروید. سوئیچ را خاموش کنید تا دوباره از این نمایشگر استفاده کنید.';
}
