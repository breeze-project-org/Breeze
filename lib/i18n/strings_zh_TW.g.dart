///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsZhTw extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZhTw({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zhTw,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh-TW>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsZhTw _root = this; // ignore: unused_field

	@override 
	TranslationsZhTw $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhTw(meta: meta ?? this.$meta);

	// Translations
	@override String get appName => 'Breeze';
	@override late final Translations$database$zh_TW database = Translations$database$zh_TW.internal(_root);
	@override late final Translations$common$zh_TW common = Translations$common$zh_TW.internal(_root);
	@override late final Translations$error$zh_TW error = Translations$error$zh_TW.internal(_root);
	@override late final Translations$navigation$zh_TW navigation = Translations$navigation$zh_TW.internal(_root);
	@override late final Translations$settings$zh_TW settings = Translations$settings$zh_TW.internal(_root);
	@override late final Translations$bookshelf$zh_TW bookshelf = Translations$bookshelf$zh_TW.internal(_root);
	@override late final Translations$comicEdit$zh_TW comicEdit = Translations$comicEdit$zh_TW.internal(_root);
	@override late final Translations$comicInfo$zh_TW comicInfo = Translations$comicInfo$zh_TW.internal(_root);
	@override late final Translations$reader$zh_TW reader = Translations$reader$zh_TW.internal(_root);
	@override late final Translations$plugin$zh_TW plugin = Translations$plugin$zh_TW.internal(_root);
	@override late final Translations$gestureLock$zh_TW gestureLock = Translations$gestureLock$zh_TW.internal(_root);
	@override late final Translations$appBootstrap$zh_TW appBootstrap = Translations$appBootstrap$zh_TW.internal(_root);
	@override late final Translations$comments$zh_TW comments = Translations$comments$zh_TW.internal(_root);
	@override late final Translations$cache$zh_TW cache = Translations$cache$zh_TW.internal(_root);
	@override late final Translations$dataBackup$zh_TW dataBackup = Translations$dataBackup$zh_TW.internal(_root);
	@override late final Translations$webdavSync$zh_TW webdavSync = Translations$webdavSync$zh_TW.internal(_root);
	@override late final Translations$realSr$zh_TW realSr = Translations$realSr$zh_TW.internal(_root);
	@override late final Translations$about$zh_TW about = Translations$about$zh_TW.internal(_root);
	@override late final Translations$oldHome$zh_TW oldHome = Translations$oldHome$zh_TW.internal(_root);
	@override late final Translations$more$zh_TW more = Translations$more$zh_TW.internal(_root);
	@override late final Translations$search$zh_TW search = Translations$search$zh_TW.internal(_root);
	@override late final Translations$discover$zh_TW discover = Translations$discover$zh_TW.internal(_root);
	@override late final Translations$searchResult$zh_TW searchResult = Translations$searchResult$zh_TW.internal(_root);
	@override late final Translations$searchBookmark$zh_TW searchBookmark = Translations$searchBookmark$zh_TW.internal(_root);
	@override late final Translations$comicList$zh_TW comicList = Translations$comicList$zh_TW.internal(_root);
	@override late final Translations$comicEntry$zh_TW comicEntry = Translations$comicEntry$zh_TW.internal(_root);
	@override late final Translations$comicFollow$zh_TW comicFollow = Translations$comicFollow$zh_TW.internal(_root);
	@override late final Translations$searchSubscription$zh_TW searchSubscription = Translations$searchSubscription$zh_TW.internal(_root);
	@override late final Translations$changelog$zh_TW changelog = Translations$changelog$zh_TW.internal(_root);
	@override late final Translations$webview$zh_TW webview = Translations$webview$zh_TW.internal(_root);
	@override late final Translations$oldRanking$zh_TW oldRanking = Translations$oldRanking$zh_TW.internal(_root);
	@override late final Translations$login$zh_TW login = Translations$login$zh_TW.internal(_root);
	@override late final Translations$fontSetting$zh_TW fontSetting = Translations$fontSetting$zh_TW.internal(_root);
	@override late final Translations$download$zh_TW download = Translations$download$zh_TW.internal(_root);
	@override late final Translations$foregroundTask$zh_TW foregroundTask = Translations$foregroundTask$zh_TW.internal(_root);
	@override late final Translations$notification$zh_TW notification = Translations$notification$zh_TW.internal(_root);
	@override late final Translations$web$zh_TW web = Translations$web$zh_TW.internal(_root);
	@override late final Translations$update$zh_TW update = Translations$update$zh_TW.internal(_root);
	@override late final Translations$dialog$zh_TW dialog = Translations$dialog$zh_TW.internal(_root);
}

// Path: database
class Translations$database$zh_TW extends Translations$database$zh_CN {
	Translations$database$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get incompatible => '資料庫不相容，請使用更新版本的軟體';
}

// Path: common
class Translations$common$zh_TW extends Translations$common$zh_CN {
	Translations$common$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get ok => '確定';
	@override String get cancel => '取消';
	@override String get save => '儲存';
	@override String get delete => '刪除';
	@override String get edit => '編輯';
	@override String get rename => '重新命名';
	@override String get add => '新增';
	@override String get create => '新增';
	@override String get refresh => '重新整理';
	@override String get loading => '載入中...';
	@override String get loadingFailed => '載入失敗';
	@override String get retry => '重試';
	@override String get reload => '重新載入';
	@override String get confirm => '確認';
	@override String get close => '關閉';
	@override String get back => '返回';
	@override String get help => '說明';
	@override String get gotIt => '知道了';
	@override String get underConstruction => '施工中';
	@override String get comingSoon => '還在寫、還在寫';
	@override String get root => '根目錄';
	@override String get remove => '移除';
	@override String get overwrite => '覆蓋';
	@override String get cancelled => '已取消';
	@override String get search => '搜尋';
	@override String get clear => '清除';
	@override String get copy => '複製';
	@override String get paste => '貼上';
	@override String get share => '分享';
	@override String get open => '開啟';
	@override String get download => '下載';
	@override String get upload => '上傳';
	@override String get import => '匯入';
	@override String get export => '匯出';
	@override String get success => '成功';
	@override String get failed => '失敗';
	@override String get error => '錯誤';
	@override String get warning => '警告';
	@override String get info => '提示';
	@override String get unknown => '未知';
	@override String get empty => '尚無資料';
	@override String get all => '全部';
	@override String get none => '無';
	@override String get default_ => '預設';
	@override String get custom => '自訂';
	@override String get enabled => '已開啟';
	@override String get disabled => '已關閉';
	@override String get followSystem => '跟隨系統';
	@override String get lightMode => '淺色模式';
	@override String get darkMode => '深色模式';
	@override String get system => '系統';
	@override String get apply => '套用';
	@override String get reset => '重設';
	@override String get next => '下一步';
	@override String get previous => '上一步';
	@override String get done => '完成';
	@override String get select => '選擇';
	@override String get selected => '已選擇';
	@override String get deselect => '取消選擇';
	@override String get selectAll => '全選';
	@override String selectedCount({required Object count}) => '已選 ${count} 項';
	@override String get yes => '是';
	@override String get no => '否';
	@override String get on => '開';
	@override String get off => '關';
	@override String get more => '更多';
	@override String get detail => '詳細資訊';
	@override String get settingSaved => '設定已儲存';
	@override String get restartToTakeEffect => '設定成功，重新啟動後生效';
}

// Path: error
class Translations$error$zh_TW extends Translations$error$zh_CN {
	Translations$error$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get generic => '出錯了';
	@override String get network => '網路錯誤';
	@override String get downloadFailed => '下載失敗';
	@override String importFailed({required Object error}) => '匯入失敗： ${error}';
	@override String get loadFailed => '載入失敗';
	@override String get saveFailed => '儲存失敗';
	@override String get permissionDenied => '權限被拒絕';
	@override String get notFound => '找不到';
	@override String get unsupportedPlatform => '目前平台不支援此功能';
	@override String missingPluginSource({required Object action}) => '缺少插件來源，無法${action}';
	@override String get operationFailed => '操作失敗';
	@override String get executionFailed => '執行失敗';
}

// Path: navigation
class Translations$navigation$zh_TW extends Translations$navigation$zh_CN {
	Translations$navigation$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get home => '首頁';
	@override String get rank => '排行榜';
	@override String get bookshelf => '書架';
	@override String get discover => '發現';
	@override String get more => '更多';
	@override String get syncSuccess => '同步成功！';
	@override String get autoSyncSuccess => '自動同步成功！';
	@override String get syncFailed => '同步失敗';
	@override String get autoSyncFailed => '自動同步失敗';
	@override String syncFailedMessage({required Object error}) => '請檢查網路連線或稍後再試。\n${error}';
	@override String get loginExpired => '登入過期，請重新登入';
	@override String get needLoginTitle => '需要登入';
	@override String get goLogin => '去登入';
}

// Path: settings
class Translations$settings$zh_TW extends Translations$settings$zh_CN {
	Translations$settings$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '設定';
	@override String get globalTitle => '設定';
	@override String get sectionDisplayAndReading => '顯示與閱讀';
	@override String get sectionGeneralAndNetwork => '一般與網路';
	@override String get sectionDataAndStorage => '資料與儲存';
	@override String get sectionRemoteDownload => '遠端下載與執行模式';
	@override String get sectionAdvanced => '高階選項';
	@override String get appearance => '外觀與顯示';
	@override String get theme => '主題模式';
	@override String get themeSubtitle => '選擇明暗主題的切換方式';
	@override String get themeColor => '主題顏色';
	@override String get themeColorSubtitle => '選擇主色，統一 App 視覺';
	@override String get language => '語言';
	@override String get languageSubtitle => '切換 App顯示語言';
	@override String get followSystemLanguage => '跟隨系統';
	@override String get languageZhCn => '簡體中文 (zh_CN)';
	@override String get languageZhTw => '繁體中文 (zh_TW)';
	@override String get languageEnUs => 'English (en_US)';
	@override String get languageChangedRestartHint => '語言設定已儲存，重新啟動 App後全部生效';
	@override String get dynamicColor => '動態色彩';
	@override String get dynamicColorSubtitle => '開啟後自動擷取內容主色';
	@override String get fontSettings => '字型設定';
	@override String get fontSettingsSubtitle => '自訂顯示字型';
	@override String get amoled => '純黑模式';
	@override String get amoledSubtitle => '開啟後使用純黑背景，適配 AMOLED';
	@override String get notchAdaptation => '異形螢幕適配';
	@override String get notchAdaptationSubtitle => '開啟後預留安全區域，避免內容被遮擋';
	@override String get showPluginHome => '顯示插件首頁';
	@override String get showPluginHomeSubtitle => '關閉後隱藏底部導覽的首頁分頁';
	@override String get showPluginCloudFavorite => '顯示雲端收藏';
	@override String get showPluginCloudFavoriteSubtitle => '關閉後隱藏底部導覽的雲端收藏分頁';
	@override String get useLegacyNavigationBar => '使用舊版底部導覽列';
	@override String get useLegacyNavigationBarSubtitle => '開啟後還原原有的貼底導覽列樣式';
	@override String get showSearchBookmark => '顯示搜尋書籤';
	@override String get showSearchBookmarkSubtitle => '關閉後隱藏「更多」頁面搜尋書籤入口與搜尋結果頁面新增按鈕';
	@override String get showSearchSubscription => '顯示搜尋訂閱';
	@override String get showSearchSubscriptionSubtitle => '關閉後隱藏追蹤更新頁面搜尋訂閱分頁與搜尋結果頁面訂閱入口，並停止更新檢查';
	@override String get showScrollbar => '顯示捲軸';
	@override String get showScrollbarSubtitle => '桌面版預設開啟，行動版預設關閉';
	@override String get alwaysShowScrollbar => '捲軸常駐';
	@override String get alwaysShowScrollbarSubtitle => '開啟後捲軸不會在停止捲動時自動隱藏';
	@override String get contentAndNetwork => '內容與網路';
	@override String get content => '內容';
	@override String get network => '網路';
	@override String get maskedKeywords => '封鎖關鍵字';
	@override String get maskedKeywordsSubtitle => '新增關鍵字，過濾不想看到的內容（僅在搜尋時生效）';
	@override String get maskedKeywordsEmpty => '尚無封鎖字詞';
	@override String get maskedKeywordsInputHint => '輸入新關鍵字...';
	@override String get maskedCommentKeywords => '留言封鎖字詞';
	@override String get maskedCommentKeywordsSubtitle => '新增關鍵字，封鎖包含這些關鍵字的留言（含巢狀留言）';
	@override String get maskedCommentKeywordsEmpty => '尚無留言封鎖字詞';
	@override String get maskedCommentKeywordsInputHint => '輸入要封鎖的關鍵字...';
	@override String get chineseConvert => '簡繁轉換';
	@override String get chineseConvertSubtitle => '將漫畫標題、簡介、章節、留言等轉換為簡體或繁體';
	@override String get chineseConvertOff => '關閉';
	@override String get chineseConvertSimplified => '簡體中文';
	@override String get chineseConvertTraditional => '繁體中文';
	@override String get proxy => '代理';
	@override String get proxySubtitle => '設定代理位址';
	@override String get proxyEnabledSubtitle => '開啟後網路請求將經過代理';
	@override String get proxyAddress => '代理位址';
	@override String get proxyHint => '請輸入代理位址（HTTP / SOCKS5）';
	@override String proxyCurrent({required Object currentProxy}) => '目前代理：${currentProxy}';
	@override String get proxyType => '代理型別';
	@override String get proxyTypeSubtitle => '選擇代理協定';
	@override String get proxyTypeHttp => 'HTTP';
	@override String get proxyTypeSocks5 => 'SOCKS5';
	@override String get doh => 'DNS over HTTPS';
	@override String get dohEnabledSubtitle => '開啟後使用 DoH 解析網域';
	@override String get dohProviders => 'DoH 端點';
	@override String dohProviderCount({required Object count}) => '已啟用 · ${count} 個端點';
	@override String get dohEmpty => '尚未設定 DoH 端點';
	@override String get dohAdd => '新增 DoH 端點';
	@override String get dohAddHint => 'https://doh.pub/dns-query';
	@override String get dohIpHint => '建議使用 IP 形式的位址以繞過 DNS 污染，例如 https://1.12.12.12/dns-query';
	@override String get dohInvalidUrl => '請輸入以 https:// 開頭的完整位址';
	@override String get dohReset => '還原預設端點';
	@override String get dohNote => 'DoH 用於防止 DNS 污染；可新增多個端點，自動使用最先回傳的有效結果。';
	@override String get blockPrivateNetwork => '內網攔截';
	@override String get blockPrivateNetworkSubtitle => '攔截指向內網 / 保留位址範圍的請求（含網域前置的 IP 直連）；預設關閉';
	@override String get updateAccelerate => '更新下載加速';
	@override String get updateAccelerateSubtitle => '開啟後優先使用代理加速 GitHub 更新連結';
	@override String get retryDownloadUntilSuccess => '下載失敗後持續重試';
	@override String get retryDownloadUntilSuccessSubtitle => '下載失敗時持續重試直到成功；回傳 404 或空資料時停止重試';
	@override String get keepDownloadHistory => '保留下載紀錄';
	@override String get keepDownloadHistorySubtitle => '下載完成後保留任務紀錄；關閉後自動清除，不影響已下載的漫畫';
	@override String get serverUrl => '伺服器位址';
	@override String get serverUrlSubtitle => 'breeze-server 的 HTTP 位址，留空表示不使用遠端下載';
	@override String get serverUrlHint => 'http://192.168.1.10:8080';
	@override String get serverUrlInvalid => '位址無效，請填寫 IP 或網域';
	@override String get serverUrlTest => '測試連線';
	@override String get serverUrlTesting => '正在連接伺服器…';
	@override String serverUrlTestSuccess({required Object version, required Object schemaVersion}) => '連線成功：v${version}（schema ${schemaVersion}）';
	@override String serverUrlTestFailed({required Object error}) => '連線失敗：${error}';
	@override String get serverUrlEmpty => '請先填寫伺服器位址';
	@override String get serverConnectTitle => '連接 breeze-server';
	@override String get serverConnectSubtitle => '網頁版沒有本機資料庫與插件執行環境，書架、插件執行與下載都在 breeze-server 上完成。填入伺服器位址後開始使用。';
	@override String get serverConnectAction => '連接';
	@override String get downloadTarget => '下載位置';
	@override String get downloadTargetSubtitle => '在本機下載；下載至伺服器需要先設定伺服器位址';
	@override String get downloadTargetLocal => '本機下載';
	@override String get downloadTargetServer => '下載至伺服器';
	@override String get downloadTargetNeedServer => '請先設定伺服器位址，再選擇下載至伺服器';
	@override String get sync => '同步';
	@override String get syncConfig => '同步設定';
	@override String get syncConfigSubtitle => '進入頁面，設定位址與驗證資訊';
	@override String get syncService => '同步服務';
	@override String get syncServiceSubtitle => '選擇服務，統一管理同步方式';
	@override String get syncServiceNone => '不啟用';
	@override String get syncServiceWebdav => 'WebDAV';
	@override String get syncServiceS3 => 'S3';
	@override String get autoSync => '自動同步';
	@override String get autoSyncSubtitle => '開啟後在背景定期同步設定';
	@override String get syncInterval => '同步間隔';
	@override String get syncIntervalSubtitle => '自動同步的執行間隔，預設 5 分鐘';
	@override String get syncIntervalValue => '間隔值';
	@override String get syncIntervalUnitLabel => '單位';
	@override String get syncIntervalUnitSecond => '秒';
	@override String get syncIntervalUnitMinute => '分鐘';
	@override String get syncIntervalUnitHour => '小時';
	@override String get syncIntervalInvalid => '請輸入大於 0 的整數';
	@override String get syncNotify => '自動同步通知';
	@override String get syncNotifySubtitle => '開啟後在同步開始與完成時提醒';
	@override String get syncSettings => '同步設定';
	@override String get syncSettingsSubtitle => '開啟後依各設定項目的修改時間同步';
	@override String get customEncryptionKey => '自訂同步金鑰';
	@override String get customEncryptionKeyDefault => '未設定，使用預設金鑰';
	@override String get customEncryptionKeySet => '已設定';
	@override String get customEncryptionKeySubtitle => '所有裝置必須使用相同金鑰，至少 8 個字元且不可包含空白字元；留空使用預設金鑰以相容舊資料，修改後需手動上傳覆蓋雲端';
	@override String get customEncryptionKeyHint => '輸入同步金鑰，留空使用預設金鑰';
	@override String get customEncryptionKeyChanged => '同步金鑰已更新';
	@override String customEncryptionKeyTooShort({required Object min}) => '同步金鑰至少需要 ${min} 位';
	@override String get customEncryptionKeyNoSpaces => '同步金鑰不可包含空白字元';
	@override String get syncKeyErrorTitle => '金鑰錯誤';
	@override String get syncKeyErrorCannotDecrypt => '目前金鑰無法解密雲端資料，請在同步設定中檢查自訂同步金鑰';
	@override String get syncKeyOverwriteConfirm => '目前金鑰無法解密雲端資料。繼續上傳會用本機資料覆蓋雲端，遠端舊資料將無法還原。要繼續嗎？';
	@override String get syncKeyContinueUpload => '繼續上傳';
	@override String get syncPlugins => '同步插件';
	@override String get syncPluginsSubtitle => '開啟後同步插件設定與安裝狀態';
	@override String get manualSyncSection => '手動同步';
	@override String get uploadToCloud => '上傳到雲端';
	@override String get uploadToCloudSubtitle => '漫畫以本機覆蓋雲端；設定與插件依各項目的修改時間同步';
	@override String get downloadFromCloud => '從雲端同步到本機';
	@override String get downloadFromCloudSubtitle => '漫畫合併到本機；設定與插件依各項目的修改時間同步';
	@override String get manualUpload => '立即上傳';
	@override String get manualDownload => '立即同步';
	@override String get manualUploadSuccess => '已上傳到雲端';
	@override String get manualDownloadSuccess => '已從雲端同步到本機';
	@override String get manualDownloadNoComicData => '雲端還沒有可用的漫畫資料（尚未上傳或資料不完整）';
	@override String get manualSyncFailed => '手動同步失敗';
	@override String get appBehavior => 'App行為';
	@override String get splashPage => '啟始頁面';
	@override String get splashPageSubtitle => '選擇啟始頁面，開啟 App 直接前往目標';
	@override String get desktopCloseBehavior => '關閉行為';
	@override String get desktopCloseBehaviorSubtitle => '選擇點選關閉按鈕時的行為';
	@override String get desktopCloseAsk => '詢問';
	@override String get desktopCloseHide => '隱藏至系統匣';
	@override String get desktopCloseClose => '直接關閉';
	@override String get showMainWindow => '顯示主視窗';
	@override String get exitApp => '退出';
	@override String get appLock => 'App鎖';
	@override String get appLockSubtitle => '開啟後進入 App需要驗證';
	@override String get autoFollowOnCollect => '收藏自動追蹤更新';
	@override String get autoFollowOnCollectSubtitle => '開啟後收藏漫畫時將自動加入追蹤更新清單';
	@override String get autoCloudCollectOnLocalFavorite => '本機收藏自動雲端收藏';
	@override String get autoCloudCollectOnLocalFavoriteSubtitle => '開啟後本機收藏成功、且雲端未收藏時自動觸發一次雲端收藏';
	@override String get leftHandMode => '左手操作最佳化';
	@override String get leftHandModeSubtitle => '開啟後將浮動按鈕等操作按鈕移到螢幕左側';
	@override String get clickCoverToStartReading => '點選封面開始閱讀';
	@override String get clickCoverToStartReadingSubtitle => '在漫畫詳細資訊頁點選封面直接開始閱讀';
	@override String get androidKeepAlive => '背景保持運作';
	@override String get androidKeepAliveSubtitle => '開啟後透過前景服務儘量保持 App在背景執行，會顯示常駐通知';
	@override String get iosBackgroundKeepAlive => 'iOS 背景保持運作（實驗性）';
	@override String get iosBackgroundKeepAliveSubtitle => '迴圈播放無聲音訊以保持下載繼續；耗電增加，來電或系統中斷可能使其失效';
	@override String get iosBackgroundKeepAliveWarningTitle => '開啟實驗性背景保持運作？';
	@override String get iosBackgroundKeepAliveWarningBody => 'App 會在背景循環播放無聲音訊來維持插件下載。這會增加耗電，來電、Siri 或系統中斷可能導致保持運作失效。';
	@override String get iosBackgroundKeepAliveWarningConfirm => '仍然開啟';
	@override String get backPressExit => '返回鍵退出';
	@override String get backPressExitSubtitle => '開啟後在首頁按返回鍵將退出 App，關閉則僅返回首頁';
	@override String get bookshelf => '書架設定';
	@override String get bookshelfSubtitle => '書架首頁 · 記住排序';
	@override String get bookshelfHomePage => '書架首頁';
	@override String get bookshelfHomePageSubtitle => '選擇書架預設顯示的分頁';
	@override String get bookshelfRememberFavoriteSort => '記住收藏排序';
	@override String get bookshelfRememberFavoriteSortSubtitle => '開啟後，收藏頁會記住你最後一次選擇的排序';
	@override String get bookshelfRememberHistorySort => '記住紀錄排序';
	@override String get bookshelfRememberHistorySortSubtitle => '開啟後，歷史頁會記住你最後一次選擇的排序';
	@override String get bookshelfRememberDownloadSort => '記住下載排序';
	@override String get bookshelfRememberDownloadSortSubtitle => '開啟後，下載頁會記住你最後一次選擇的排序';
	@override String get detailLayout => '詳細資訊版面';
	@override String get detailLayoutSubtitle => '開啟後漫畫清單顯示為橫排詳細資訊樣式，含作者與分類資訊';
	@override String get showFavoriteBadge => '封面收藏標記';
	@override String get showFavoriteBadgeSubtitle => '在已收藏漫畫的封面左上角顯示星號標記';
	@override String get reverseChapters => '章節倒序';
	@override String get reverseChaptersSubtitle => '開啟後漫畫詳細資訊頁章節預設倒序顯示';
	@override String get comicDetail => '漫畫詳細資訊頁';
	@override String get comicDetailSubtitle => '自訂功能按鈕等詳細資訊頁顯示樣式';
	@override String get comicDetailActions => '功能按鈕';
	@override String get comicDetailShowLike => '按讚';
	@override String get comicDetailShowLikeSubtitle => '在功能按鈕區顯示按讚按鈕';
	@override String get comicDetailShowComment => '留言';
	@override String get comicDetailShowCommentSubtitle => '在功能按鈕區顯示留言按鈕';
	@override String get comicDetailShowLocalCollect => '本機收藏';
	@override String get comicDetailShowLocalCollectSubtitle => '在功能按鈕區顯示本機收藏按鈕';
	@override String get comicDetailShowCloudCollect => '雲端收藏';
	@override String get comicDetailShowCloudCollectSubtitle => '在功能按鈕區顯示雲端收藏按鈕';
	@override String get storage => '儲存';
	@override String get cache => '快取';
	@override String get clearCache => '清除快取';
	@override String get clearCacheConfirm => '確定要清除所有快取檔案嗎？此操作無法復原。';
	@override String get calculatingCache => '計算中...';
	@override String get calculateCacheFailed => '計算失敗';
	@override String get dataBackup => '資料匯入/匯出';
	@override String get dataBackupSubtitle => '備份或還原 App資料與下載的漫畫';
	@override String get includeDownloaded => '包含下載的漫畫';
	@override String get exportData => '匯出資料';
	@override String get importData => '匯入資料';
	@override String get customExportPath => '自訂匯出路徑';
	@override String get imageProcessing => '圖片處理';
	@override String get realSr => '圖片超解析度（實驗性）';
	@override String get realSrSubtitle => '試驗性功能，可能不穩定';
	@override String get eink => '電子墨水螢幕';
	@override String get einkSubtitle => '翻頁動畫 · 全螢幕重新整理 · 載入';
	@override String get einkPageTitle => '電子墨水螢幕適配';
	@override String get einkDetected => '已識別為電子墨水螢幕裝置';
	@override String get einkNotDetected => '未識別到電子墨水螢幕裝置，可手動開啟';
	@override String get einkEnabled => '啟用電子墨水螢幕模式';
	@override String get einkEnabledSubtitle => '去除動畫，並讓螢幕定期全螢幕重新整理';
	@override String get einkSectionAnimation => '動畫與過渡';
	@override String get einkNoRouteTransition => '去除頁面切換動畫';
	@override String get einkNoRouteTransitionSubtitle => '進入和退出頁面直接出圖，不做滑動淡入';
	@override String get einkNoScrollBounce => '去除捲動回彈';
	@override String get einkNoScrollBounceSubtitle => '長圖模式拖到邊界直接停住';
	@override String get einkSectionLoading => '載入';
	@override String get einkSectionRefresh => '重新整理';
	@override String get einkRefreshMode => '全螢幕重新整理方式';
	@override String get einkRefreshNone => '不重新整理';
	@override String get einkRefreshWhite => '白畫面刷新';
	@override String get einkRefreshFull => '黑白全畫面刷新';
	@override String get einkRefreshHint => '全螢幕重新整理會閃一次白或黑白，用來清掉上一頁殘影。';
	@override String get einkRefreshNow => '立即全螢幕重新整理';
	@override String get einkRefreshDone => '已完成全螢幕重新整理';
	@override String get einkAutoRefreshTurns => '每翻 N 頁自動全螢幕重新整理';
	@override String get einkAutoRefreshOff => '不自動重新整理';
	@override String get einkShowRefreshButton => '顯示重新整理按鈕';
	@override String get einkShowRefreshButtonSubtitle => '閱讀頁角落常駐，隨時手動全螢幕重新整理';
	@override String get einkNoSpinner => '載入時不顯示旋轉載入動畫';
	@override String get einkNoSpinnerSubtitle => '旋轉載入動畫會讓電子墨水螢幕反覆局部刷新並留下殘影';
	@override String get autoRealSr => '自動超解析度';
	@override String get resolutionThreshold => '解析度門檻值';
	@override String get debug => '除錯';
	@override String get logAddress => '記錄轉送位址';
	@override String get logAddressSubtitle => '設定後即時轉送記錄至指定位址';
	@override String get memoryDebug => '記憶體除錯';
	@override String get memoryDebugSubtitle => '開啟後在介面顯示記憶體使用量資訊';
	@override String get blockRustHttpRequests => '攔截 Rust HTTP 請求';
	@override String get blockRustHttpRequestsSubtitle => '開啟後 Rust 端所有 HTTP 請求都會直接失敗，不會傳送到網路';
	@override String get forceEnableImpeller => '強制啟用 Impeller';
	@override String get forceEnableImpellerSubtitle => 'Android 實驗性渲染後端';
	@override String get colorPreview => '來看看顏色';
	@override String get colorPreviewSubtitle => '開啟調色頁面，快速預覽主題色';
	@override String get qjsRuntimeDebug => 'QJS Runtime 除錯';
	@override String get qjsRuntimeDebugSubtitle => '手動輸入 Runtime ID，擷取除錯快照';
	@override String get qjsRuntimeSnapshot => '除錯快照';
	@override String get qjsRuntimeIdLabel => 'Runtime ID';
	@override String get qjsRuntimeIdHint => '例如 0a0e5858-a467-4702-994a-79e608a4589d';
	@override String get qjsRuntimeCapture => '擷取快照';
	@override String get qjsRuntimeCapturing => '擷取中';
	@override String get qjsRuntimeCopyOutput => '複製輸出';
	@override String get qjsRuntimeNoOutput => '尚無輸出';
	@override String get qjsRuntimeFillId => '請先輸入 Runtime ID';
	@override String qjsRuntimeCapturedAt({required Object dateTime}) => '已擷取 ${dateTime}';
	@override String qjsRuntimeCaptureFailed({required Object error}) => '擷取失敗： ${error}';
	@override String get qjsRuntimeNoCopyContent => '目前沒有可複製的內容';
	@override String get qjsRuntimeCopied => '已複製到剪貼簿';
	@override String get colorPreviewVariableFont => 'Variable Font 測試';
	@override String colorPreviewFontLoaded({required Object path}) => '已載入： ${path}';
	@override String get colorPreviewNoFont => '還沒載入字型，先試推薦範例或手動選擇一個 TTF/OTF 檔案。';
	@override String get colorPreviewLoadRecommended => '載入推薦範例';
	@override String get colorPreviewSelectFont => '選擇字型檔案';
	@override String get colorPreviewByWeight => '按 fontWeight 渲染';
	@override String get colorPreviewByVariableAxis => '按 variable axis 渲染';
	@override String get colorPreviewSystemDefault => '系統預設字型對照';
	@override String get colorPreviewLoadingFont => '正在載入字型...';
	@override String get colorPreviewLoadSuccess => '載入成功，可以直接比較不同字重。';
	@override String colorPreviewLoadFailed({required Object error}) => '載入失敗： ${error}';
	@override String get colorRed => '紅色';
	@override String get colorPink => '粉紅色';
	@override String get colorPurple => '紫色';
	@override String get colorDeepPurple => '深紫色';
	@override String get colorIndigo => '靛藍色';
	@override String get colorBlue => '藍色';
	@override String get colorLightBlue => '淺藍色';
	@override String get colorCyan => '青色';
	@override String get colorTeal => '藍綠色';
	@override String get colorGreen => '綠色';
	@override String get colorLightGreen => '淺綠色';
	@override String get colorLime => '萊姆綠';
	@override String get colorYellow => '黃色';
	@override String get colorAmber => '琥珀色';
	@override String get colorOrange => '橘色';
	@override String get colorDeepOrange => '深橘色';
	@override String get colorBrown => '棕色';
	@override String get colorGrey => '灰色';
	@override String get colorBlueGrey => '藍灰色';
	@override String get coremlDebug => 'CoreML 超解析度除錯';
	@override String get coremlDebugSubtitle => '使用絕對路徑模型測試 CoreML 超解析度';
	@override String get aboutAndMore => '關於與更多';
	@override String get changelog => '更新紀錄';
	@override String get changelogSubtitle => '檢視各個版本的更新紀錄';
	@override String get aboutApp => '關於 App';
	@override String get aboutAppSubtitle => '關於 Breeze 的詳細資訊';
	@override String get pluginManagement => '插件管理';
	@override String get debugMode => '除錯模式';
	@override String get debugAddress => '除錯位址';
	@override String get notSet => '未設定';
	@override String get clientMode => '執行模式';
	@override String get clientModeTitle => '執行模式與伺服器連線';
	@override String get clientModeSubtitle => '純本機使用本機資料，或連接 breeze-server 使用完整 C/S 功能';
	@override String get clientModeLocal => '純本機模式';
	@override String get clientModeServer => '完整 C/S 模式';
	@override String get clientModeLocalDesc => '資料與插件都在本機執行，無需伺服器';
	@override String get clientModeServerDesc => '資料與插件執行在 breeze-server，便於多裝置共享';
	@override String clientModeCurrent({required Object mode}) => '目前：${mode}';
	@override String get clientModeWebForced => '瀏覽器版固定使用伺服器端模式，無法切換到純本機';
	@override String get clientModeRestartTitle => '需要重新啟動';
	@override String get clientModeRestartBody => '執行模式已儲存，重新啟動 App後生效。';
	@override String get clientModeRestartNow => '立即重新啟動';
	@override String get clientModeRestartLater => '稍後';
	@override String get clientModeSwitched => '執行模式已儲存，重新啟動 App後生效';
	@override String get clientNetwork => '用戶端本機網路（本機 / 連伺服器端用）';
	@override String get clientNetworkSubtitle => '本機代理、DoH 與內網策略；連線遠端伺服器端時同樣生效';
	@override String get serverNetwork => '伺服器端網路（插件與下載對外連線）';
	@override String get serverNetworkSubtitle => '作用於 breeze-server 的插件請求、圖片代理與下載';
	@override String get serverNetworkProxy => '伺服器端 HTTP 代理';
	@override String get serverNetworkProxyHint => 'http://127.0.0.1:7890';
	@override String get serverNetworkSocks5 => '伺服器端 SOCKS5 代理';
	@override String get serverNetworkSocks5Hint => '127.0.0.1:1080';
	@override String get serverNetworkTlsVerify => '驗證伺服器端 TLS 憑證';
	@override String get serverNetworkTlsVerifySubtitle => '關閉後接受自簽憑證（與用戶端預設一致）';
	@override String get serverNetworkAllowPrivate => '允許伺服器端存取內部網路';
	@override String get serverNetworkAllowPrivateSubtitle => '關閉後伺服器端攔截內網 / 保留位址範圍';
	@override String get serverNetworkBlockedRequests => '封鎖伺服器端插件請求';
	@override String get serverNetworkBlockedRequestsSubtitle => '僅用於離線除錯';
	@override String serverNetworkLoadFailed({required Object error}) => '讀取伺服器端網路設定失敗：${error}';
	@override String get serverNetworkUnavailable => '尚未連接伺服器端，無法讀取伺服器端網路設定';
	@override String get serverNetworkWebHint => '瀏覽器由自身管理網路；這裡設定的是伺服器端（插件與下載對外連線）的網路。';
	@override String get serverSwitchToLocal => '切換回純本機模式';
	@override String get serverSwitchToLocalSubtitle => '伺服器端連不上時仍可繼續使用本機資料';
	@override String get serverNetworkSaved => '伺服器端網路設定已儲存';
	@override String get serverStorage => '伺服器端儲存';
	@override String get serverStorageSubtitle => 'breeze-server 的下載內容、快取與資料庫佔用';
	@override String get serverStorageCache => '伺服器端快取';
	@override String get serverStorageDownloads => '伺服器端下載內容';
	@override String get serverStorageDatabase => '伺服器端資料庫';
	@override String get serverStorageTotal => '伺服器端總使用量';
	@override String serverStorageLoadFailed({required Object error}) => '讀取伺服器端儲存失敗：${error}';
	@override String get serverStorageUnavailable => '尚未連接伺服器端，無法讀取伺服器端儲存';
	@override String get serverStorageRefresh => '重新整理伺服器端儲存';
	@override String get serverStorageClear => '清除伺服器端快取';
	@override String get serverStorageClearSubtitle => '只刪除伺服器端的快取與暫存檔案，下載內容與資料庫不受影響';
	@override String serverStorageCleared({required Object size}) => '已清除伺服器端快取：${size}';
	@override String serverStorageClearFailed({required Object error}) => '清除伺服器端快取失敗：${error}';
	@override String get syncServerModeNotice => '完整 C/S 模式下資料只存在伺服器端，雲端同步交由伺服器端處理；用戶端這邊的 WebDAV / S3 在此模式下不啟用。';
	@override String get syncServerCardTitle => '伺服器端雲端同步';
	@override String get syncServerCardSubtitle => '同步由 breeze-server 執行，對外請求走伺服器端的代理 / DoH / TLS 設定。';
	@override String get syncServerStatus => '狀態';
	@override String get syncServerStatusNever => '從未同步';
	@override String get syncServerStatusRunning => '同步中';
	@override String get syncServerStatusSucceeded => '上次同步成功';
	@override String get syncServerStatusFailed => '上次同步失敗';
	@override String get syncServerDeviceId => '伺服器端同步裝置 ID';
	@override String get syncServerAutoSyncOn => '伺服器端按目前間隔在背景自動同步';
	@override String get syncServerAutoSyncOff => '伺服器端背景自動同步未啟用';
	@override String get syncServerNotConfigured => '伺服器端還沒有可用的同步服務，請先填寫 WebDAV / S3 並儲存。';
	@override String get syncServerBusy => '伺服器端已有同步正在執行，請稍後再試';
	@override String syncServerLastSyncedAt({required Object time}) => '最近成功：${time}';
	@override String syncServerLastError({required Object error}) => '最近錯誤：${error}';
	@override String get syncServerSettingsSection => '伺服器端同步設定';
	@override String get syncNow => '立即同步';
	@override String get syncTestConnection => '測試連線';
	@override String get syncTestSuccess => '連線成功';
	@override String get syncForceUpload => '強制覆蓋上傳';
	@override String get syncForceUploadSubtitle => '略過解密預先檢查，直接用本機資料覆蓋雲端';
	@override String get syncForceUploadSuccess => '已強制覆蓋雲端資料';
	@override String get syncServerSyncSuccess => '伺服器端同步完成';
	@override String get downloadBehavior => '下載行為';
}

// Path: bookshelf
class Translations$bookshelf$zh_TW extends Translations$bookshelf$zh_CN {
	Translations$bookshelf$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '書架';
	@override String get favorite => '收藏';
	@override String get history => '紀錄';
	@override String get download => '下載';
	@override String get filter => '篩選';
	@override String get display => '顯示';
	@override String get hideFolders => '不顯示資料夾';
	@override String get hideFolderComics => '隱藏資料夾及內部漫畫';
	@override String get searchFolder => '搜尋資料夾';
	@override String get noMatchingFolder => '沒有符合的資料夾';
	@override String get gridColumns => '格狀欄數';
	@override String get gridColumnsAuto => '自動';
	@override String gridColumnsCount({required Object count}) => '${count} 列';
	@override String get searchList => '搜尋清單';
	@override String get newFolder => '新增資料夾';
	@override String get reorderFolders => '資料夾排序';
	@override String get resetFolderOrder => '還原預設';
	@override String get reorderFoldersHint => '拖動右側手柄或長按行調整目前目錄的資料夾順序';
	@override String get pinFolderToTop => '置頂';
	@override String get changeFolderCover => '更換封面';
	@override String get folderCoverAuto => '自動（使用最新加入的漫畫）';
	@override String get folderCoverEmpty => '該資料夾裡還沒有漫畫';
	@override String get manage => '管理';
	@override String get importComic => '匯入漫畫';
	@override String get importExternalComic => '匯入外部漫畫';
	@override String get importExternalStarted => '開始匯入外部漫畫';
	@override String get importExternalFolder => '選擇資料夾';
	@override String get importExternalFolderHint => '掃描資料夾中的圖片與壓縮檔';
	@override String get importExternalArchive => '選擇壓縮檔';
	@override String get importExternalArchiveHint => '支援 CBZ / CBR / CB7 / CBT';
	@override String importExternalCompleted({required Object title, required Object chapters, required Object images}) => '匯入完成：${title}（${chapters} 章 / ${images} 張圖）';
	@override String get importUncategorized => '未分類';
	@override String get folderHint => '書架說明';
	@override String get removeFromFolder => '移出資料夾';
	@override String get deleteFavorite => '刪除收藏';
	@override String get deleteHistory => '刪除瀏覽紀錄';
	@override String get deleteDownload => '刪除下載紀錄';
	@override String confirmDeleteSelected({required Object count}) => '確定要刪除選取的 ${count} 筆紀錄嗎？';
	@override String deletedRecords({required Object count}) => '已刪除 ${count} 筆紀錄';
	@override String get noFilterSource => '尚無可篩選的插件來源';
	@override String get sort => '排序';
	@override String get sortDesc => '時間(晚→早)';
	@override String get sortAsc => '時間(早→晚)';
	@override String get viewSortDesc => '觀看時間(晚→早)';
	@override String get viewSortAsc => '觀看時間(早→晚)';
	@override String get source => '漫畫來源';
	@override String get deselectAll => '取消全選';
	@override String get renameFolder => '重新命名收藏資料夾';
	@override String get createFolder => '新增收藏資料夾';
	@override String get folderActions => '資料夾';
	@override String get dissolveFolders => '解散資料夾';
	@override String get dissolveDescription => '確認解散資料夾？';
	@override String get pendingItems => '待新增專案';
	@override String get addItems => '新增專案';
	@override String get multiSelect => '多選';
	@override String get copyTo => '複製到';
	@override String get batchExport => '批次匯出';
	@override String get batchDeleteFailed => '批次刪除失敗';
	@override String get deleteSelected => '刪除已選取項目';
	@override String get cancel => '取消選擇';
	@override String selectedCount({required Object count}) => '已選擇 ${count} 項';
	@override String folderComicCount({required Object count}) => '${count} 本';
	@override String get selectTargetFolder => '選擇目標資料夾（可多選）';
	@override String get confirmDeleteFolderTitle => '確認刪除';
	@override String get confirmDeleteFolderContent => '確定要刪除該資料夾嗎？資料夾內的內容會被連同內容一併刪除。';
	@override String get confirmRemoveComicTitle => '從資料夾移除';
	@override String confirmRemoveComicContent({required Object title}) => '確定要從目前資料夾移除《${title}》嗎？';
	@override String get importComicZipOnly => '開始匯入漫畫（僅支援 zip）';
	@override String get importStarted => '開始匯入漫畫（僅支援 zip）';
	@override String importCompleted({required Object title}) => '匯入完成：${title}';
	@override String get comicExists => '漫畫已存在';
	@override String confirmOverwriteImport({required Object title}) => '《${title}》已經存在於下載清單中，是否覆蓋匯入？';
	@override String get noExportableComics => '選取的專案中沒有可匯出的漫畫';
	@override String batchExportCompleted({required Object success, required Object total}) => '批次匯出完成：${success}/${total}';
	@override String batchExportFailed({required Object error}) => '批次匯出失敗： ${error}';
	@override String get confirmDeleteSelectedTitle => '確認刪除';
	@override String get confirmDeleteSelectedContent => '確定要刪除選取的資料夾和漫畫嗎？資料夾會連同內容一併刪除。';
	@override String get cancelSelect => '取消選擇';
	@override String get selectAll => '全選';
	@override String get moveTo => '移動到';
	@override String get addToFolder => '加入資料夾';
	@override String get folderName => '資料夾名稱';
	@override String get createSubfolder => '在此資料夾下新增子資料夾';
	@override String get helpContent => '• 收藏和書架是連動的：收藏一本漫畫，它會出現在書架裡；只有把這本漫畫從所有收藏資料夾裡都刪除，才會自動取消收藏。\n• 在漫畫詳細資訊頁「取消收藏」，會一次從所有收藏資料夾裡移除這本漫畫。\n• 下載也是一樣：只有把一本漫畫從所有下載資料夾裡都刪除，才會自動刪除它的下載檔案。';
	@override String get folderCreated => '資料夾建立成功';
	@override String get noComic => '還沒有漫畫';
	@override String get noHistory => '還沒有閱讀紀錄';
	@override String get noDownload => '還沒有下載紀錄';
	@override String get nothingHere => '什麼都沒有';
	@override String get deleteAllDownloadRecordsAndFiles => '刪除所有下載紀錄及其檔案';
	@override String get clearHistoryRecords => '清除瀏覽紀錄';
	@override String get confirmDeleteAllDownloadsContent => '確定要刪除所有下載紀錄及其檔案嗎？此操作無法復原！';
	@override String get confirmClearHistoryContent => '確定要清除瀏覽紀錄嗎？此操作無法復原！';
	@override String get allDownloadRecordsAndFilesDeleted => '所有下載紀錄及其檔案已刪除';
	@override String get historyRecordsCleared => '瀏覽紀錄已清除';
	@override String get batchExportTitle => '選擇匯出方式';
	@override String get batchExportSubtitle => '請選擇批次匯出為壓縮檔或資料夾';
	@override String get importCancelled => '已取消匯入';
	@override String importEpisodeFallback({required Object index}) => '第${index}集';
	@override String get importMissingJson => '匯入目錄缺少必要的 JSON 檔案';
	@override String get importVersionUnsupported => '該版本無法匯入，請使用較新的軟體版本匯出後匯入';
	@override String get importMissingSource => '該匯出檔案缺少來源資訊，請使用新版軟體重新匯出後再匯入';
	@override String get importMissingComicId => '無法取得漫畫 ID';
	@override String get importNoComicDir => '未在壓縮檔中找到可匯入的漫畫目錄';
	@override String get importMultipleComicDirs => '壓縮檔中包含多個漫畫目錄，請每次只匯入一本';
	@override String importComicExistsUncovered({required Object title}) => '漫畫《${title}》已存在，未覆蓋匯入';
	@override String get folderNameEmpty => '資料夾名稱不可空白';
	@override String get folderNameSlash => '資料夾名稱不可包含 /';
	@override String get folderNameExists => '目前路徑下已存在同名資料夾';
	@override String targetFolderNameExists({required Object name}) => '目標位置已存在同名資料夾：${name}';
	@override String get cannotMoveFolderToSelf => '無法將資料夾移動至本身';
	@override String get cannotMoveParentToChild => '無法將父資料夾移動到子資料夾中';
	@override String get cannotCopyFolderToSelfOrChild => '不能複製資料夾至本身或其子資料夾下';
	@override String get moveFoldersOnlyOneTarget => '移動資料夾時只能選擇一個目標資料夾';
	@override String confirmDeleteSelectedFavorites({required Object count}) => '確定要刪除選取的 ${count} 筆收藏紀錄嗎？';
	@override String confirmDeleteSelectedHistory({required Object count}) => '確定要刪除選取的 ${count} 筆瀏覽紀錄嗎？';
	@override String confirmDeleteSelectedDownloads({required Object count}) => '確定要刪除選取的 ${count} 筆下載紀錄及檔案嗎？';
}

// Path: comicEdit
class Translations$comicEdit$zh_TW extends Translations$comicEdit$zh_CN {
	Translations$comicEdit$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '編輯漫畫';
	@override String get lockedTitle => '暫時不能編輯';
	@override String get lockedMessage => '該漫畫還有未完成的下載任務，請先在下載任務頁完成或取消。';
	@override String get basicInfo => '基本資訊';
	@override String get chapters => '章節';
	@override String get images => '圖片';
	@override String get comicTitle => '漫畫標題';
	@override String get titleHint => '輸入新的漫畫標題';
	@override String get changeCover => '更換封面';
	@override String get chooseFromComic => '從漫畫圖片選擇';
	@override String get chooseCoverImage => '選擇封面圖片';
	@override String get saveTitle => '儲存標題';
	@override String get titleEmpty => '標題不可空白';
	@override String get chapterName => '章節名稱';
	@override String get chapterNameHint => '輸入章節名稱';
	@override String get chapterNameEmpty => '章節名稱不可空白';
	@override String get addChapter => '新增章節';
	@override String get addChapterHint => '輸入新章節名稱';
	@override String get renameChapter => '重新命名章節';
	@override String get deleteChapter => '刪除章節';
	@override String deleteChapterConfirm({required Object name}) => '確定刪除章節「${name}」及其未被使用的圖片嗎？';
	@override String pagesCount({required Object count}) => '${count} 頁';
	@override String get emptyChapter => '本章尚無圖片';
	@override String get selectChapter => '選擇章節';
	@override String get noChapters => '還沒有章節';
	@override String get moveToChapter => '移動到章節';
	@override String selectedCount({required Object count}) => '已選 ${count} 張';
	@override String movedCount({required Object count}) => '已移動 ${count} 張圖片';
	@override String get deleteImagesTitle => '刪除圖片';
	@override String deleteImagesMessage({required Object count}) => '確定刪除選取的 ${count} 張圖片嗎？';
	@override String deletedCount({required Object count}) => '已刪除 ${count} 張圖片';
	@override String get selectAll => '全選';
	@override String get clearSelection => '取消選擇';
	@override String get reorderHint => '長按拖動排序';
	@override String get saveSuccess => '已儲存';
	@override String get coverUpdated => '封面已更新';
	@override String get chapterAdded => '章節已新增';
	@override String get chapterRenamed => '章節已重新命名';
	@override String get chapterDeleted => '章節已刪除';
	@override String get importChapters => '匯入章節';
	@override String get importImages => '匯入圖片';
	@override String get chaptersImported => '章節已匯入';
	@override String imagesImported({required Object count}) => '已匯入 ${count} 張圖片';
	@override String get editVolume => '編輯分卷';
	@override String get volumeHint => '輸入分卷名稱，留空表示不分組';
	@override String volumeLabel({required Object name}) => '分卷：${name}';
	@override String get volumeUpdated => '分卷已更新';
	@override String get imageMissing => '圖片檔案缺失';
	@override String get busy => '處理中...';
	@override String get notFound => '下載紀錄不存在';
	@override String get loadFailed => '載入失敗';
}

// Path: comicInfo
class Translations$comicInfo$zh_TW extends Translations$comicInfo$zh_CN {
	Translations$comicInfo$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get follow => '加入追蹤更新';
	@override String get unfollow => '不再追蹤更新';
	@override String get exportComic => '匯出漫畫';
	@override String get cloudCollect => '雲端收藏';
	@override String get cloudCollectDisabled => '該插件尚不支援此功能';
	@override String get collectingToCloud => '正在收藏至雲端...';
	@override String get removingCloudCollection => '正在取消雲端收藏...';
	@override String get cloudCollectSuccess => '雲端收藏成功';
	@override String get cloudUncollectSuccess => '已取消雲端收藏';
	@override String get cloudCollectIncomplete => '雲端收藏操作未完成';
	@override String get discontinued => '此漫畫已下架';
	@override String likes({required Object count}) => '按讚 ${count}';
	@override String comments({required Object count}) => '留言 ${count}';
	@override String get collect => '收藏';
	@override String get download => '下載';
	@override String get downloadForbidden => '該插件尚不支援此功能';
	@override String get addedToCollection => '已新增收藏';
	@override String get removedFromCollection => '已取消收藏';
	@override String get confirmUncollectTitle => '確認取消收藏';
	@override String get confirmUncollectContent => '此操作會刪除該漫畫在所有資料夾的紀錄，確定要刪除嗎？';
	@override String get commentForbidden => '該插件尚不支援此功能';
	@override String get commentForbiddenTitle => '禁止留言';
	@override String get chooseLocalFavoriteFolders => '選擇本機收藏資料夾';
	@override String get back => '返回';
	@override String get exportTitle => '選擇匯出方式';
	@override String get exportSubtitle => '請選擇將漫畫匯出為壓縮檔還是資料夾：';
	@override String get folder => '資料夾';
	@override String get zip => '壓縮檔';
	@override String get exportSuccess => '匯出成功';
	@override String get detailsNotLoaded => '目前詳細資訊尚未載入完成';
	@override String get followed => '已加入追蹤更新';
	@override String get unfollowed => '已取消追蹤更新';
	@override String get confirmUnfollowTitle => '取消追蹤更新';
	@override String confirmUnfollowContent({required Object title}) => '確定不再追蹤更新《${title}》嗎？';
	@override String get noChapters => '尚無章節資訊';
	@override String get chapterList => '章節目錄';
	@override String get preview => '預覽';
	@override String episodeCount({required Object count}) => '${count} 話';
	@override String episodeFallback({required Object index}) => '${index}';
	@override String episodeLabel({required Object index}) => '${index}';
	@override String groupEpisodeCount({required Object count}) => '${count} 話';
	@override String get untitledGroup => '未分組';
	@override String get downloadGroup => '下載此分組';
	@override String get author => '作者';
	@override String get tags => '標籤';
	@override String get works => '作品';
	@override String views({required Object count}) => '瀏覽次數：${count}';
	@override String updateTime({required Object time}) => '更新時間：${time}';
	@override String get startRead => '開始閱讀';
	@override String get continueRead => '繼續閱讀';
	@override String get lastRead => '上次讀到';
	@override String get chapters => '章節';
	@override String get related => '相關推薦';
	@override String get description => '簡介';
	@override String get collapse => '收合';
	@override String get expandFullText => '展開全文';
	@override String get readHistory => '閱讀紀錄';
	@override String copied({required Object label}) => '已複製：${label}';
	@override String copiedToClipboard({required Object name}) => '已將 ${name} 複製到剪貼簿';
	@override String get liking => '按讚中...';
	@override String get unliking => '取消按讚中...';
	@override String get likeSuccess => '按讚成功';
	@override String get unlikeSuccess => '已取消按讚';
	@override String get likeDisabled => '該插件尚不支援此功能';
	@override String localCollectFailed({required Object error}) => '本機收藏失敗： ${error}';
	@override String likeFailed({required Object error}) => '按讚失敗： ${error}';
	@override String loadFailedWithError({required Object error}) => '${error}\n載入失敗，請重試。';
	@override String get exportPermissionDenied => '未授予所有檔案存取權限，匯出已取消';
	@override String exportFailedWithError({required Object error}) => '匯出失敗，請重試。\n${error}';
	@override String exportDirectory({required Object displayPath}) => '匯出目錄：${displayPath}';
	@override String get exportPathTooLong => '匯出目錄路徑過長，無法建立有效的匯出結構';
	@override String get zipExportPathTooLong => '指定的 zip 匯出路徑超出系統路徑長度限制';
	@override String get downloadPathTooLong => '下載目錄路徑過長，無法建立有效的 zip 檔案路徑';
	@override String get uniqueFileNameTooLong => '無法為章節建立不重複的檔名：超出路徑長度限制';
	@override String exportFolderComplete({required Object title}) => '漫畫${title}匯出為資料夾完成';
	@override String exportZipComplete({required Object title}) => '漫畫${title}匯出為 zip 完成';
	@override String exportComicNotFound({required Object comicId}) => '找不到可匯出的下載漫畫： ${comicId}';
	@override String get exportZipWriteFailed => '伺服器端匯出返回空資料，寫檔案失敗';
	@override String get pluginInvalidFavorited => '插件未回傳有效 favorited 狀態';
	@override String get pluginInvalidLiked => '插件未回傳有效 liked 狀態';
	@override String get addToCustomFolder => '新增到自訂收藏資料夾';
	@override String addedToFolder({required Object name}) => '已新增到收藏資料夾： ${name}';
	@override String get skipAdd => '略過/不新增';
	@override String get confirmAdd => '確定新增';
	@override String resolveComicIdFailed({required Object type}) => '無法解析閱讀 comicId：${type}';
	@override String resolveEpsCountFailed({required Object type}) => '無法解析閱讀章節數： ${type}';
}

// Path: reader
class Translations$reader$zh_TW extends Translations$reader$zh_CN {
	Translations$reader$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pageMode => '翻頁模式';
	@override String get fullscreen => '全螢幕模式';
	@override String get leftHandMode => '左手模式';
	@override String get rightHandMode => '右手模式';
	@override String get reverseHorizontalPageTurn => '反轉左右方向鍵';
	@override String get reverseHorizontalPageTurnSubtitle => '交換左右方向鍵的翻頁方向，適合從右到左的日漫';
	@override String get webtoonTapPageTurn => '條漫點選翻動';
	@override String get enableWebtoonTapPageTurn => '允許點選上下翻動';
	@override String get webtoonTapPageTurnSubtitle => '條漫模式下點選上方/下方區域翻動，中央區域仍用於開啟操作列';
	@override String get readingMode => '閱讀模式';
	@override String get perComicReadMode => '啟用本漫畫設定';
	@override String get perComicReadModeSubtitle => '僅目前漫畫生效';
	@override String get perComicFollowGlobal => '跟隨全域設定';
	@override String get perComicGlobalIs => '全域設定為';
	@override String get perComicThisComic => '本漫畫';
	@override String get infoDisplay => '資訊項目顯示';
	@override String get pageNumber => '頁碼';
	@override String get pageNumberSubtitle => '顯示目前頁/總頁數';
	@override String get networkStatus => '網路狀態';
	@override String get networkStatusSubtitle => 'Linux 下可能不準確';
	@override String get battery => '電量';
	@override String get time => '時間';
	@override String get verticalPositionTop => '頂部';
	@override String get verticalPositionBottom => '底部';
	@override String get horizontalPositionLeft => '左側';
	@override String get horizontalPositionCenter => '置中';
	@override String get horizontalPositionRight => '右側';
	@override String get readingDirectionLtr => '從左到右';
	@override String get readingDirectionRtl => '從右到左';
	@override String get readingDirectionVertical => '從上到下';
	@override String get webtoon => '條漫';
	@override String get singlePageLtr => '單頁式（從左到右）';
	@override String get singlePageRtl => '單頁式（從右到左）';
	@override String get doublePage => '雙頁閱讀';
	@override String get doublePageSubtitle => '在目前閱讀模式中啟用雙頁並排';
	@override String get doublePageSeamless => '雙頁無縫';
	@override String get doublePageSeamlessSubtitle => '左右各佔一半寬度，按圖片比例獨立顯示並消除中間留白';
	@override String get doublePageLeadingBlank => '首頁留白';
	@override String get doublePageLeadingBlankSubtitle => '在每章最前插入一頁空白，使配對整體錯一位';
	@override String get landscapeReader => '橫向閱讀';
	@override String get landscapeReaderSubtitle => '閱讀時切換為橫向，離開後還原原來的方向';
	@override String get autoDoublePage => '橫向自動雙頁';
	@override String get autoDoublePageSubtitle => '橫向時自動切換為雙頁，直向時自動切換回單頁';
	@override String get showStatusBar => '顯示狀態列';
	@override String get showStatusBarSubtitle => '閱讀時保留頂部狀態列，僅隱藏底部導覽列';
	@override String get themeMode => '系統模式';
	@override String get autoRead => '自動閱讀';
	@override String get autoReadSubtitle => '開啟後自動捲動';
	@override String get autoReadHidePauseButton => '隱藏暫停按鈕';
	@override String get autoReadHidePauseButtonSubtitle => '自動閱讀繼續執行，但不顯示閱讀頁上的暫停/播放按鈕';
	@override String get autoReadSmooth => '平滑捲動';
	@override String get autoReadSmoothSubtitle => '條漫模式下連續勻速捲動，關閉則按間隔分段前往';
	@override String get webtoonScrollDistance => '條漫捲動距離';
	@override String get webtoonScrollInterval => '條漫捲動間隔';
	@override String get singlePageScrollInterval => '單頁式捲動間隔';
	@override String get preload => '預載入';
	@override String get preloadImageCount => '預載入圖片數量';
	@override String get preloadImageCountSubtitle => '提前下載目前閱讀位置之後的圖片';
	@override String get preloadChapterCount => '預載入章節數量';
	@override String get preloadChapterCountSubtitle => '提前載入後續章節資訊';
	@override String get imageDecodeMode => '圖片解碼模式';
	@override String get imageDecodeSmart => '智慧高畫質';
	@override String get imageDecodeSmartSubtitle => '平時按螢幕像素解碼省記憶體；放大後自動對目前頁面切換為原圖解析度';
	@override String get imageDecodeScreen => '螢幕像素';
	@override String get imageDecodeScreenSubtitle => '一律按螢幕物理像素寬度解碼，最省記憶體，但低解析度螢幕放大後會變模糊';
	@override String get imageDecodeOriginal => '原圖解析度';
	@override String get imageDecodeOriginalSubtitle => '一律按原圖完整解析度解碼，清晰度最高但會佔用更多記憶體';
	@override String get background => '閱讀背景';
	@override String get auto => '自動';
	@override String get black => '黑色';
	@override String get white => '白色';
	@override String get grey => '灰色';
	@override String get readingExperience => '閱讀體驗';
	@override String get disableAnimation => '關閉翻頁動畫';
	@override String get disableAnimationSubtitle => '關閉整頁翻頁動畫，小幅捲動動畫不受影響';
	@override String get readFilter => '閱讀濾鏡（僅深色模式）';
	@override String get readFilterSubtitle => '僅在閱讀介面生效，可降低夜間閱讀亮度';
	@override String get filterIntensity => '濾鏡強度';
	@override String get einkOptimization => '電子墨水螢幕最佳化（僅橫向）';
	@override String get einkOptimizationSubtitle => '翻頁後先白畫面再顯示圖片';
	@override String get einkDelay => '白畫面時長';
	@override String get sidePadding => '兩側留白';
	@override String get sidePaddingSubtitle => '自訂左右留白比例';
	@override String get sidePaddingPercent => '每側留白比例';
	@override String get batterySubtitle => '預設關閉，可按需開啟';
	@override String get timeSubtitle => '顯示目前時間';
	@override String get infoBarPosition => '資訊列位置';
	@override String get showInStatusBar => '顯示在狀態列';
	@override String get showInStatusBarSubtitle => '開啟後，頂部資訊列會進入系統狀態列區域';
	@override String get edgePadding => '邊緣間距';
	@override String get infoBarStyle => '資訊列樣式';
	@override String get backgroundOpacity => '背景不透明度';
	@override String get fontSize => '字型大小';
	@override String get allHiddenNotice => '目前已全部關閉，閱讀頁中的資訊列會完全隱藏。';
	@override String get edgePaddingDisabled => '橫向在中間時，邊緣間距不會生效。';
	@override String get settings => '閱讀';
	@override String get previousChapter => '上一話';
	@override String get nextChapter => '下一話';
	@override String get backToHome => '返回首頁';
	@override String get jumpToChapterTitle => '前往章節';
	@override String jumpToChapterMessage({required Object chapter}) => '要前往 ${chapter} 嗎？';
	@override String get selectChapter => '選擇章節';
	@override String get chapterOrderAsc => '正序';
	@override String get chapterOrderDesc => '倒序';
	@override String get locateCurrentChapter => '定位至目前章節';
	@override String get enterFullscreen => '全螢幕（f11）';
	@override String get exitFullscreen => '結束全螢幕';
	@override String get chapterTransition => '章節銜接中';
	@override String get showChapterTransitionCard => '章節銜接卡片';
	@override String get showChapterTransitionCardSubtitle => '在章節之間顯示銜接卡片，關閉後直接銜接下一話內容';
	@override String get transitionSwipeToLoad => '繼續翻頁載入';
	@override String get transitionLoaded => '載入完成';
	@override String get transitionLoadFailedRetry => '載入失敗，點選重試';
	@override String get pullDownToPrevChapter => '繼續下拉前往上一話';
	@override String get releaseToJumpPrevChapter => '放開前往上一話';
	@override String get releaseToLoadPrevChapter => '放開載入上一話';
	@override String get pullUpToNextChapter => '繼續上拉前往下一話';
	@override String get releaseToJumpNextChapter => '放開前往下一話';
	@override String get releaseToLoadNextChapter => '放開載入下一話';
	@override String get chapterNotDownloaded => '章節未下載';
	@override String loadFailedWithResult({required Object result}) => '${result}\n載入失敗';
	@override String chapterOrder({required Object order}) => '章節 ${order}';
	@override String get doubleTapAction => '連按兩下操作';
	@override String get doubleTapZoom => '連按兩下縮放';
	@override String get doubleTapZoomSubtitle => '連按兩下圖片可在縮放和還原之間切換';
	@override String get doubleTapOpenMenu => '連按兩下開啟操作列';
	@override String get doubleTapOpenMenuSubtitle => '連按兩下頁面開啟操作列（與連按兩下縮放互斥）';
	@override String get volumeKeyPageTurn => '音量鍵翻頁';
	@override String get enableVolumeKeyPageTurn => '啟用音量鍵翻頁';
	@override String get volumeKeyPageTurnSubtitle => '開啟後可用音量鍵上下翻頁/滑動';
	@override String get experimentalFeatures => '實驗性功能';
	@override String get zoomedContinuousScroll => '條漫放大後連續捲動';
	@override String get zoomedContinuousScrollSubtitle => '僅條漫模式。放大後單指上下拖動可繼續捲動；手勢異常時請關閉';
	@override String get webtoonScrollSection => '條漫滑動';
	@override String get webtoonScrollLimit => '限制條漫滑動速度';
	@override String get webtoonScrollLimitSubtitle => '降低單次滑動後的慣性滑動距離並關閉連續滑動加速';
	@override String get webtoonScrollSpeed => '滑動慣性強度';
	@override String get screenHeightPercent => '% 螢幕高度';
	@override String get milliseconds => 'ms';
	@override String get percent => '%';
	@override String get pixels => 'px';
	@override String get gesture => '手勢';
	@override String get infoBar => '資訊列';
	@override String get pauseAutoRead => '暫停自動閱讀';
	@override String get resumeAutoRead => '繼續自動閱讀';
	@override String imageLoadFailedRetry({required Object error}) => '${error}\n載入失敗，點選重試';
	@override String imageSavedTo({required Object path}) => '圖片已儲存至： ${path}';
	@override String get imageSavedToAlbum => '圖片已儲存到相簿！';
	@override String get imageSaveFailed => '圖片儲存失敗！';
	@override String get saveImagePermissionDenied => '儲存失敗： 請在系統設定中授予相簿存取權限';
	@override String imageSaveFailedWithError({required Object error}) => '儲存失敗： ${error}';
}

// Path: plugin
class Translations$plugin$zh_TW extends Translations$plugin$zh_CN {
	Translations$plugin$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get store => '插件商店';
	@override String get searchHint => '搜尋插件名稱或作者...';
	@override String get localInstall => '本機安裝';
	@override String get networkInstall => '網路安裝';
	@override String get cloudPlugins => '雲端插件';
	@override String get loginSuccess => '請在網頁中完成登入，Breeze 會自動同步 Cookie';
	@override String get chromiumFallbackUnsupported => '目前平台不支援外部 Chromium 自動登入備援';
	@override String get switchingToExternalBrowser => '內建 WebView 登入受限，正在切換外部瀏覽器...';
	@override String get chromiumNotFound => '未偵測到 Chromium 瀏覽器，請先安裝 Chrome';
	@override String browserSwitched({required Object browser}) => '已切換到 ${browser}，登入完成後會自動同步 Cookie';
	@override String invalidLink({required Object url}) => '無效連結： ${url}';
	@override String cannotOpenLink({required Object url}) => '無法開啟連結： ${url}';
	@override String readLocalPluginFailed({required Object error}) => '讀取本機插件失敗： ${error}';
	@override String unsupportedLocalFileType({required Object fileName}) => '不支援的本機檔案型別，僅支援 .js / .cjs / .br 檔案：${fileName}';
	@override String get addFromNetwork => '從網路新增插件';
	@override String get urlCannotBeEmpty => 'URL 不可空白';
	@override String get startInstall => '開始安裝';
	@override String pluginSettingsTitle({required Object name}) => '${name} 設定';
	@override String get debugConfigUpdated => '插件除錯設定已更新';
	@override String get debugUrlServerHint => '完整 C/S 模式下由伺服器端擷取該位址';
	@override String get deletePlugin => '刪除插件';
	@override String get confirmDeletePlugin => '確認刪除該插件？此操作將刪除插件及其相關資料。';
	@override String deleteFailed({required Object error}) => '刪除失敗： ${error}';
	@override String get pluginDeleted => '插件已刪除';
	@override String executeFailed({required Object error}) => '執行失敗： ${error}';
	@override String get deletePluginSubtitle => '完全刪除插件，並刪除相關資料';
	@override String get debugMode => '除錯模式';
	@override String get debugAddress => '除錯位址';
	@override String get accountLogin => '帳號登入';
	@override String get accountLoginSubtitle => '前往登入';
	@override String get pluginDetail => '插件詳細資訊';
	@override String get pluginDetailSubtitle => '檢視插件介紹與首頁';
	@override String get pluginSettings => '插件設定';
	@override String get noUserInfo => '尚無使用者資訊';
	@override String get operations => '操作';
	@override String get management => '插件管理';
	@override String get installed => '已安裝';
	@override String get notInstalled => '未安裝';
	@override String get update => '更新';
	@override String get install => '安裝';
	@override String get uninstall => '解除安裝';
	@override String get author => '作者';
	@override String get version => '版本';
	@override String get description => '說明';
	@override String get repo => '倉庫';
	@override String get homepage => '首頁';
	@override String get githubRepo => 'GitHub 倉庫';
	@override String get download => '下載';
	@override String get downloadUpdate => '下載更新';
	@override String get overwriteInstall => '覆蓋安裝';
	@override String get updateAvailable => '可更新';
	@override String get installSuccess => '安裝成功';
	@override String get overwriteInstallSuccess => '覆蓋安裝成功';
	@override String get noCloudPlugins => '尚無雲端插件';
	@override String get noMatchingPlugins => '沒有符合的插件';
	@override String get networkInstallHint => '請輸入插件指令碼 URL';
	@override String cloudPluginsLoadFailed({required Object error}) => '雲端插件清單載入失敗： ${error}';
	@override String installingFromCloud({required Object name}) => '正在下載並安裝 ${name}...';
	@override String updatingFromCloud({required Object name}) => '正在更新 ${name}...';
	@override String overwritingFromCloud({required Object name}) => '正在覆蓋安裝 ${name}...';
	@override String get installingFromLocal => '正在安裝本機插件...';
	@override String get installingFromNetwork => '正在下載網路插件...';
	@override String cloudDownloadFailed({required Object error}) => '雲端下載失敗： ${error}';
	@override String networkDownloadFailed({required Object error}) => '網路下載插件失敗： ${error}';
	@override String get remoteAssetNotFound => '遠端插件檔案不存在（404），可能已被刪除或版本已更新，請稍後重試或檢查更新位址';
	@override String get githubRateLimited => 'GitHub 存取受限（疑似 IP 被限速），請稍後重試或切換網路；若插件確實不存在也會顯示 404';
	@override String get remoteReturnedWebPage => '遠端回傳了網頁而非插件檔案，通常是遠端檔案不存在或連結已失效，請檢查插件倉庫的更新位址';
	@override String get remoteEmptyResponse => '遠端回傳內容為空，請稍後重試或檢查更新位址';
	@override String remoteAccessDenied({required Object status}) => '遠端拒絕存取（HTTP ${status}），請檢查網路或稍後重試';
	@override String remoteServerError({required Object status}) => '遠端伺服器異常（HTTP ${status}），請稍後重試';
	@override String remoteHttpError({required Object status}) => '遠端請求失敗（HTTP ${status}），請稍後重試';
	@override String get downloadedScriptInvalid => '下載到的檔案不是有效的插件指令碼（疑似網頁或錯誤頁），請檢查遠端檔案是否存在後再試';
	@override String get downloadedScriptCorrupted => '下載到的插件檔案已損壞或解壓縮失敗，請稍後重試';
	@override String get networkUnstableRetry => '網路不穩定，下載失敗，請檢查網路後重試';
	@override String cloudVersion({required Object version}) => '雲端 ${version}';
	@override String localVersion({required Object version}) => '本機 ${version}';
	@override String loginTitle({required Object name}) => '${name} 登入';
	@override String get cookieSynced => '登入 Cookie 已同步';
	@override String get executeSuccess => '執行成功';
	@override String get userInfoTitle => '使用者資訊';
	@override String get userInfoLoadFailed => '使用者資訊載入失敗';
	@override String get unnamedAction => '未命名操作';
	@override String get pluginSettingsLoading => '插件設定載入中...';
	@override String get pluginSettingsLoadFailed => '插件設定載入失敗';
	@override String get actionNotExecutable => '動作不可執行： 缺少 fnPath';
	@override String get saved => '已儲存';
	@override String get close => '關閉';
	@override String get sync => '同步';
	@override String get syncSubtitle => '透過 npm / updateUrl 檢查並更新插件';
	@override String get syncing => '正在同步插件...';
	@override String get syncSuccess => '同步成功';
	@override String syncFailed({required Object error}) => '同步失敗： ${error}';
	@override String get updateSubtitle => '透過網路 URL 或本機檔案手動重新安裝目前插件';
	@override String get updateFromNetwork => '從網路安裝';
	@override String get updateFromLocal => '從本機安裝';
	@override String get updateChooseSource => '選擇安裝方式';
	@override String get updating => '正在更新插件...';
	@override String get updateSuccess => '更新成功';
	@override String updateFailed({required Object error}) => '更新失敗： ${error}';
	@override String get uuidMismatch => '插件 id 不一致，無法安裝';
	@override String currentVersion({required Object version}) => '目前版本 ${version}';
	@override String get alreadyLatest => '已是最新版本';
	@override String get settingsBackup => '設定備份與還原';
	@override String get settingsBackupSubtitle => '匯出或匯入插件的設定與儲存資料';
	@override String get exportSettings => '匯出設定';
	@override String get exportSettingsSubtitle => '匯出插件儲存的資料、ID 與版本號';
	@override String get exportSettingsSuccess => '插件設定匯出成功';
	@override String exportSettingsSavedTo({required Object path}) => '已儲存至：${path}';
	@override String exportSettingsFailed({required Object error}) => '匯出插件設定失敗：${error}';
	@override String get importSettings => '匯入設定';
	@override String get importSettingsSubtitle => '從備份檔案還原插件設定與儲存資料';
	@override String get importSettingsConfirmTitle => '匯入插件設定';
	@override String get importSettingsOverwriteWarning => '匯入設定將會覆蓋目前插件先前儲存的所有資料，是否繼續？';
	@override String importSettingsIdMismatchWarning({required Object importedId, required Object currentId}) => '插件 ID 不一致：檔案為 ${importedId}，目前為 ${currentId}。';
	@override String importSettingsVersionMismatchWarning({required Object importedVersion, required Object currentVersion}) => '插件版本不一致：檔案為 ${importedVersion}，目前為 ${currentVersion}。';
	@override String get importSettingsInvalidFile => '無效的插件設定檔案';
	@override String get importSettingsSuccess => '插件設定匯入成功';
	@override String importSettingsFailed({required Object error}) => '匯入插件設定失敗：${error}';
}

// Path: gestureLock
class Translations$gestureLock$zh_TW extends Translations$gestureLock$zh_CN {
	Translations$gestureLock$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get gestureTitle => '手勢解鎖';
	@override String get gestureHint => '請繪製手勢密碼';
	@override String get pinTitle => '輸入 PIN';
	@override String get pinHint => '請輸入重設 PIN';
	@override String get atLeast4Points => '至少連接 4 個點';
	@override String get confirmGesture => '請再次繪製以確認';
	@override String get gestureNotMatch => '兩次繪製不一致';
	@override String get setSuccess => '設定成功';
	@override String get forgotPassword => '忘記密碼';
	@override String get incorrectPassword => '手勢密碼不正確，請重試';
	@override String get resetPin => '重設 PIN';
	@override String get pin => 'PIN';
	@override String get pinDescription => 'PIN 可用於重設手勢密碼，忘記手勢密碼與 PIN 後將無法進入軟體，請妥善保管 PIN';
	@override String get pinMinLength => 'PIN 需至少 4 位數';
	@override String get pinNotMatch => '兩次輸入的 PIN 不一致';
	@override String get pinIncorrect => 'PIN 不正確，請重試';
	@override String get appLocked => 'App已鎖定';
	@override String get verifyToUnlock => '請先完成手勢驗證';
	@override String get resetGesturePassword => '重設手勢密碼';
	@override String get resetPinHint => '請輸入設定時儲存的重設 PIN';
	@override String get passwordCleared => '密碼已清除，請重新設定';
	@override String get setupHintFirst => '請連線至少 4 個點';
	@override String get setupHintConfirm => '請再次繪製相同手勢';
	@override String get setupErrorMinPoints => '至少連接 4 個點';
	@override String get setupErrorMismatch => '兩次手勢不一致，請重新設定';
	@override String get pinHintMinDigits => '至少 4 位數';
}

// Path: appBootstrap
class Translations$appBootstrap$zh_TW extends Translations$appBootstrap$zh_CN {
	Translations$appBootstrap$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get initializing => '初始化中...';
	@override String get verifyGesture => '請驗證手勢密碼';
	@override String get pinVerifyFailed => 'PIN 驗證未通過';
	@override String get unlockCancelled => '已取消解鎖';
	@override String get enteringApp => '驗證成功，正在進入 App';
}

// Path: comments
class Translations$comments$zh_TW extends Translations$comments$zh_CN {
	Translations$comments$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get retry => '重試';
	@override String get noComments => '尚無留言';
	@override String get loadMore => '載入更多';
	@override String get collapseReplies => '收合回覆';
	@override String replyCount({required Object count}) => '${count} 則回覆';
	@override String get noReplies => '尚無回覆';
	@override String get loadMoreReplies => '載入更多回覆';
	@override String get postComment => '發表留言';
	@override String get postCommentHint => '輸入留言內容';
	@override String get postReply => '回覆留言';
	@override String get postReplyHint => '輸入回覆內容';
	@override String get cancel => '取消';
	@override String get confirm => '確認';
	@override String get postSuccess => '發表成功';
	@override String postFailed({required Object error}) => '發表失敗： ${error}';
	@override String get anonymous => '匿名使用者';
}

// Path: cache
class Translations$cache$zh_TW extends Translations$cache$zh_CN {
	Translations$cache$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '快取設定';
	@override String get currentCache => '目前快取';
	@override String get clearCache => '清除快取';
	@override String get clearCacheConfirm => '確定要清除所有快取檔案嗎？此操作無法復原。';
	@override String get cleared => '快取已清除';
	@override String get clearFailed => '清除失敗';
	@override String get cacheSize => '快取大小';
	@override String get recalculate => '重新計算';
	@override String get manualClear => '手動清除快取';
	@override String get manualClearSubtitle => '立即刪除所有快取檔案';
	@override String get clear => '清理';
	@override String get cacheLimit => '快取限制';
	@override String get sizeLimit => '快取上限';
	@override String get sizeLimitSubtitle => '達到上限後將自動清除舊快取';
	@override String get autoClean => '自動清除快取';
	@override String get autoCleanSubtitle => '關閉後將不再自動清除任何快取';
	@override String get calculating => '計算中...';
	@override String get calculateFailed => '計算失敗';
}

// Path: dataBackup
class Translations$dataBackup$zh_TW extends Translations$dataBackup$zh_CN {
	Translations$dataBackup$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get serverExportHint => '完整 C/S 模式下備份由伺服器端匯出（JSON）';
	@override String get serverImportHint => '選擇伺服器端匯出的 .json 備份檔案';
	@override String get webDownloadStarted => '已開始下載備份檔案';
	@override String get webDownloadFailed => '瀏覽器下載失敗';
	@override String get serverImportConfirm => '將從備份還原伺服器端資料，目前資料會被覆蓋。';
	@override String get serverImportSuccess => '伺服器端資料已還原';
	@override String get title => '資料匯入/匯出';
	@override String get exportSection => '匯出';
	@override String get importSection => '匯入';
	@override String get includeDownloads => '包含下載的漫畫';
	@override String get includeDownloadsSubtitle => '匯出時一併打包已下載的漫畫檔案';
	@override String get exportData => '匯出資料';
	@override String get exportDataSubtitle => '將設定與資料打包為 zip';
	@override String get importData => '匯入資料';
	@override String get importDataSubtitle => '從 zip 檔案還原資料';
	@override String get selectExportDirFailed => '選擇匯出目錄失敗';
	@override String get exporting => '正在匯出，請稍候…';
	@override String get exportSuccess => '匯出成功';
	@override String savedTo({required Object path}) => '已儲存到：${path}';
	@override String get exportShareHint => '請在彈出的分享選單中選擇「儲存到檔案」以儲存備份。';
	@override String get exportFailed => '匯出失敗';
	@override String get processingBackup => '正在處理備份檔案…';
	@override String get selectBackupFailed => '選擇備份檔案失敗';
	@override String get readingBackup => '正在讀取備份資訊…';
	@override String get readBackupFailed => '讀取備份失敗';
	@override String get importing => '正在匯入，請稍後…';
	@override String get importFailed => '匯入失敗';
	@override String get importTitle => '匯入資料';
	@override String get importConfirm => '匯入將覆蓋目前 App內的所有資料，要繼續嗎？';
	@override String get includesDownloadsWarning => '該備份包含下載的漫畫檔案，匯入時會先刪除本機現有的下載檔案。';
	@override String get versionMismatch => '版本不一致，資料匯入可能會發生問題，要繼續嗎？';
	@override String exportedVersion({required Object version}) => '匯出資料版本：${version}';
	@override String currentVersion({required Object version}) => '目前 App版本：${version}';
	@override String get kContinue => '繼續';
	@override String get importSuccess => '匯入成功';
	@override String get restartPrompt => '資料匯入成功，請重新啟動 App以生效。';
}

// Path: webdavSync
class Translations$webdavSync$zh_TW extends Translations$webdavSync$zh_CN {
	Translations$webdavSync$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '雲端同步設定';
	@override String serviceTitle({required Object service}) => '${service} 同步設定';
	@override String get noneTip => '請先在設定中選擇同步服務，再回到這裡填寫設定。';
	@override String get deleteConfig => '刪除設定';
	@override String get testAndSave => '測試連線並儲存';
	@override String get faq => '常見問題';
	@override String get webdavHost => 'WebDAV 位址';
	@override String get username => '帳號';
	@override String get password => '密碼';
	@override String get s3Endpoint => '服務位址(Endpoint)';
	@override String get s3EndpointHint => '如： s3.amazonaws.com';
	@override String get s3AccessKey => 'Access Key';
	@override String get s3SecretKey => 'Secret Key';
	@override String get s3Bucket => '儲存貯體名稱 (Bucket)';
	@override String get s3Region => '區域(Region)（可選）';
	@override String get s3Port => '連接埠（可選）';
	@override String get useSsl => '使用 HTTPS/SSL';
	@override String get pathStyle => '路徑樣式 (Path-Style)';
	@override String get pathStyleSubtitle => '自行架設 MinIO 通常需要開啟此選項';
	@override String get connectingWebdav => '正在連接 WebDAV 伺服器...';
	@override String get webdavConnected => 'WebDAV 連線成功，已儲存設定。';
	@override String webdavConnectFailed({required Object error}) => '連線失敗，請檢查網路連線或 WebDAV 位址是否正確。\n${error}';
	@override String get invalidPort => '連接埠格式不正確，請輸入 0-65535 的數字。';
	@override String get connectingS3 => '正在連接 S3 服務...';
	@override String get s3Connected => 'S3 連線成功，已儲存設定。';
	@override String s3ConnectFailed({required Object error}) => '連線失敗，請檢查 S3 設定是否正確。\n${error}';
	@override String get close => '關閉';
	@override String get success => '成功';
	@override String get error => '錯誤';
	@override String get faqMarkdown => '### 可以同步哪些內容？\n- 目前同步嗶咔瀏覽紀錄、禁漫收藏和禁漫歷史。\n\n### WebDAV 如何設定？\n- 填寫 WebDAV 位址、帳號、密碼，點選測試連線並儲存即可。\n\n### S3 如何設定？\n- Endpoint 範例：`s3.amazonaws.com`、`s3.filebase.com`、`play.min.io`。\n- 如果是自行架設 MinIO，可填寫自訂連接埠，必要時關閉 SSL。\n\n### 自動同步間隔是多久？\n- 每 5 分鐘自動同步一次。\n\n### 如何手動觸發一次同步？\n- 在同步設定頁面測試連線並儲存後會觸發一次同步。\n- 或在設定中切換一次自動同步開關。';
}

// Path: realSr
class Translations$realSr$zh_TW extends Translations$realSr$zh_CN {
	Translations$realSr$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '圖片超解析度（實驗性）';
	@override String get unlimited => '不限制';
	@override String get modelDownloadFailed => '模型下載失敗';
	@override String get generalSection => '一般';
	@override String get autoUpscaleSection => '自動超解析度';
	@override String get autoUpscale => '自動超解析度';
	@override String get autoUpscaleSubtitleUnavailable => '模型未下載，開啟後無法自動超解析度';
	@override String get autoUpscaleSubtitleAvailable => '下載或載入圖片時自動呼叫超解析度';
	@override String get conditionSection => '超解析度條件';
	@override String get resolutionThreshold => '解析度門檻值';
	@override String get resolutionThresholdSubtitle => '僅當圖片寬度小於該值時才自動超解析度';
	@override String get performanceSection => '效能';
	@override String get concurrency => '同時處理數量';
	@override String get concurrencySubtitle => '高階顯示卡可適當提高，行動裝置或效能較低時不建議設定高於 1 的同時處理數量';
	@override String get tileSize => '圖塊大小';
	@override String get tileSizeSubtitle => '遇到當機可設定較小值，0為不分割圖塊，桌面版可嘗試設定為0';
	@override String get ohosUseCpu => '使用 CPU 超解析度';
	@override String get ohosUseCpuSubtitle => '預設使用 Vulkan GPU 加速，如果超解析度時出現閃退可以開啟此開關';
	@override String get modelSection => '模型';
	@override String get model => '模型';
	@override String get modelSubtitle => '切換模型系列會重設對應的變體選項';
	@override String get noiseLevel => '降噪等級';
	@override String get noiseLevelSubtitle => '該選項依所選模型而定';
	@override String get blockInfo => '圖塊資訊';
	@override String get blockInfoTooltip => 'blockSize 是模型輸入尺寸，包含反射邊距；\n內容區塊 = blockSize - 2×shrinkSize，才是真正拼合輸出的區域。';
	@override String blockInfoFormat({required Object contentSize, required Object blockSize, required Object shrinkSize}) => '內容區塊 ${contentSize}×${contentSize}，模型輸入 ${blockSize}×${blockSize}（含 ${shrinkSize}px 反射邊距）';
	@override String get androidSuperResolution => 'Android 超解析度';
	@override String get androidSuperResolutionSubtitle => '目前使用 waifu2x upconv 動畫風格模型，2 倍放大';
	@override String get desktopStrategy => '超解析度策略';
	@override String get desktopStrategySubtitle => '效率優先使用 waifu2x，品質優先使用 Real-CUGAN';
	@override String get desktopNoiseLevel => '降噪等級';
	@override String get desktopNoiseLevelSubtitle => '保守適合普通漫畫，降噪等級越高塗抹感越強';
	@override String get modelManagementSection => '模型管理';
	@override String get downloadingModel => '正在下載模型';
	@override String get modelReady => '模型已就緒';
	@override String get redownload => '重新下載';
	@override String get deleteModel => '刪除模型';
	@override String get deleteModelConfirm => '確定要刪除已下載的超解析度模型嗎？刪除後需要重新下載才能使用。';
	@override String get modelDeleted => '模型已刪除';
	@override String get modelDeleteFailed => '模型刪除失敗';
	@override String get modelNotDownloaded => '模型未下載';
	@override String get modelNotDownloadedSubtitle => '使用超解析度前需要先下載模型';
	@override String get downloadModel => '下載模型';
	@override String get manualDownload => '手動下載模型';
	@override String get manualDownloadUnsupported => '目前平台不支援手動下載超解析度模型';
	@override String get openDownloadUrl => '開啟連結';
	@override String get openDownloadUrlFailed => '開啟連結失敗';
	@override String get importModel => '匯入模型壓縮檔';
	@override String get importModelSubtitle => '選擇手動下載的 7z 壓縮檔，匯入時會驗證格式與模型內容';
	@override String get importModelAction => '選擇檔案';
	@override String get modelImportSuccess => '模型匯入成功';
	@override String get modelImportFailed => '模型匯入失敗';
	@override String get modeEfficiency => '效率優先';
	@override String get modeQuality => '品質優先';
	@override String get noiseConservative => '保守';
	@override String get noise0 => '無降噪';
	@override String get noise1 => '降噪 1';
	@override String get noise2 => '降噪 2';
	@override String get noise3 => '降噪 3';
	@override String get variantWaifu2xAnime => 'waifu2x upconv 動漫';
	@override String variantRealCuganDenoise({required Object noise}) => 'Real-CUGAN 降噪 ${noise}';
	@override String get coremlSpeed => '速度優先 (waifu2x)';
	@override String get coremlQuality => '品質優先 (Real-CUGAN)';
	@override String get coremlNoise0 => '降噪 0';
	@override String get coremlNoDenoise => '無降噪';
	@override String get coremlInputHint => '輸入圖片絕對路徑或 asset 路徑';
	@override String get coremlStartUpscale => '開始超解析度';
	@override String get coremlStatusFillInput => '請填寫輸入圖片路徑';
	@override String get coremlStatusNoModelFile => '目前模型系列沒有可用的模型檔案';
	@override String get coremlStatusPreparing => '正在準備資源...';
	@override String get coremlStatusUpscaling => '正在超解析度...';
	@override String coremlStatusDone({required Object outputPath, required Object size}) => '完成\n${outputPath}\nsize: ${size} bytes';
	@override String coremlStatusFailed({required Object error}) => '失敗： ${error}';
	@override String get coremlModelOption => '模型選項（降噪等級）';
	@override String get coremlGeneralOption => '一般選項（放大倍率）';
	@override String get coremlTileInfo => '圖塊資訊';
}

// Path: about
class Translations$about$zh_TW extends Translations$about$zh_CN {
	Translations$about$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '關於 App';
	@override String version({required Object version}) => '版本號： ${version}';
	@override String get loading => '載入中...';
	@override String get fetchFailed => '取得失敗';
	@override String get networkError => '網路錯誤';
	@override String get projectAddress => '專案連結';
	@override String get projectAddressDesc => '喜歡這個專案嗎？點個 Star 支持一下吧！';
	@override String get projectLink => '前往 GitHub 倉庫 (breeze-project-org/Breeze) ⭐';
	@override String get contact => '聯絡方式';
	@override String get contactDesc => '有任何想法或問題，歡迎來找我聊聊~';
	@override String get telegramDesc => 'Telegram 交流群組';
	@override String get matrixDesc => '不需手機號碼即可註冊，與 Telegram 群組訊息互通';
	@override String get feedback => '回報與建議';
	@override String get feedbackDesc => '發現 Bug 或有新的想法？';
	@override String get feedbackLink => '在 GitHub Issues 中提出';
	@override String get contributors => '貢獻者';
	@override String contributorsCount({required Object count}) => '${count}人';
	@override String contributionsTooltip({required Object login, required Object count}) => '${login} (${count} 次提交)';
	@override String get disclaimer => '免責宣告';
	@override String get disclaimerTitle => '開源專案免責宣告';
	@override String get disclaimerItem1Title => '1. 專案性質與宣告';
	@override String get disclaimerItem1Content => '本專案為開源軟體，由本人獨立開發並維護。專案以「原樣」形式提供，開發者不對專案的功能完整性、穩定性、安全性或適用性作出任何明示或暗示的擔保。';
	@override String get disclaimerItem2Title => '2. 責任限制';
	@override String get disclaimerItem2Content => '開發者對因使用、修改或散布本專案（包括但不限於直接使用、二次開發或整合至其他專案）而導致的任何直接、間接、特殊、附帶或後果性損害不承擔任何責任。這些損害可能包括但不限於資料遺失、裝置損壞、業務中斷、利潤損失或其他經濟損失。';
	@override String get disclaimerItem3Title => '3. 使用者責任';
	@override String get disclaimerItem3Content => '使用者在使用本專案時，應自行評估其適用性並承擔所有風險。使用者須確保其使用行為符合所在國家或地區的法律法規及道德規範。開發者不對使用者因違反法律法規或不當使用本專案而導致的任何後果負責。';
	@override String get disclaimerItem4Title => '4. 第三方依賴與資源';
	@override String get disclaimerItem4Content => '本專案可能依賴或引用第三方函式庫、工具、服務或其他資源。開發者不對這些第三方資源的內容、功能、安全性或合法性負責。使用者應自行評估並承擔使用第三方資源的風險。';
	@override String get disclaimerItem5Title => '5. 無擔保宣告';
	@override String get disclaimerItem5Content => '開發者明確宣告不對本專案提供任何形式的擔保，包括但不限於：適銷性擔保；特定用途適用性擔保；不侵犯第三方權利擔保；無錯誤或無中斷執行擔保。';
	@override String get disclaimerItem6Title => '6. 專案修改與終止';
	@override String get disclaimerItem6Content => '開發者保留隨時修改、暫停或終止本專案的權利，且不需提前通知使用者。開發者不對因專案修改、暫停或終止而導致的任何後果負責。';
	@override String get disclaimerItem7Title => '7. 貢獻者責任';
	@override String get disclaimerItem7Content => '如果本專案接受外部貢獻，貢獻者的行為僅代表其個人立場，不代表開發者的觀點或立場。開發者對貢獻者的行為及其貢獻內容不承擔責任。';
	@override String get disclaimerItem8Title => '8. 法規遵循';
	@override String get disclaimerItem8Content => '使用者在使用本專案時，應確保其行為符合所在國家或地區的法律法規。開發者不對使用者因違反法律法規而導致的任何後果負責。';
	@override String get disclaimerImportant => '重要提醒';
	@override String get disclaimerImportantContent => '在使用本專案之前，請仔細閱讀並理解本免責宣告。如果您不同意本宣告的任何條款，請立即停止使用本專案。繼續使用本專案即表示您已閱讀、理解並同意本免責宣告的全部內容。';
	@override String get checkUpdate => '檢查更新';
	@override String get alreadyLatest => '已是最新版本';
	@override String get updateAvailable => '發現新版本';
	@override String get license => '開源授權';
	@override String get privacy => '隱私政策';
}

// Path: oldHome
class Translations$oldHome$zh_TW extends Translations$oldHome$zh_CN {
	Translations$oldHome$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '首頁';
	@override String get search => '搜尋';
	@override String get hotSearch => '熱門搜尋';
	@override String get navigation => '導覽';
	@override String get recommend => '推薦';
	@override String get latest => '最新';
	@override String get cloudFavorite => '雲端收藏';
	@override String get list => '清單';
	@override String get function => '功能';
	@override String get close => '關閉';
	@override String get loadFailedRetry => '載入失敗，請重試。';
	@override String loadSectionFailed({required Object title, required Object error}) => '載入 ${title} 失敗\n${error}';
	@override String get empty => '尚無內容';
	@override String get loadMoreFailed => '載入更多失敗，點選重試';
	@override String get loadMore => '點選載入更多';
	@override String get noMore => '沒有更多內容了';
}

// Path: more
class Translations$more$zh_TW extends Translations$more$zh_CN {
	Translations$more$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get common => '常用';
	@override String get others => '其他';
	@override String get downloadTasks => '下載任務';
	@override String get sync => '同步';
	@override String get comicFollow => '追蹤更新';
	@override String get changelog => '更新紀錄';
	@override String get newBadge => '新';
}

// Path: search
class Translations$search$zh_TW extends Translations$search$zh_CN {
	Translations$search$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '搜尋';
	@override String get searchHint => '搜尋...';
	@override String get selectSource => '選擇漫畫來源';
	@override String get advancedSearchNotSupported => '目前插件不支援高階搜尋';
	@override String get advancedSearchOptions => '高階搜尋選項';
	@override String get notSelected => '未選擇';
	@override String selectedCount({required Object count}) => '已選擇 ${count} 項';
	@override String get history => '搜尋紀錄';
	@override String get clearHistory => '清除紀錄';
	@override String get newestFirst => '目前：最新搜尋在前';
	@override String get oldestFirst => '目前：最早搜尋在前';
	@override String get descending => '時間由新到舊';
	@override String get ascending => '時間由舊到新';
	@override String get noHistory => '尚無搜尋紀錄';
	@override String get noMatchingHistory => '沒有符合的搜尋紀錄';
	@override String get tipsTitle => '🔍 搜尋技巧';
	@override String get exactSearchTitle => '精準搜尋（同時滿足）';
	@override String get exactSearchExample => '全彩（空格）+人妻';
	@override String get exactSearchDesc => '顯示同時包含這兩個標籤的結果';
	@override String get excludeSearchTitle => '排除搜尋（排除某類）';
	@override String get excludeSearchExample => '全彩（空格）-人妻';
	@override String get excludeSearchDesc => '顯示"全彩"但排除含"人妻"的結果';
	@override String get fuzzySearchTitle => '模糊搜尋（包含任一）';
	@override String get fuzzySearchExample => '全彩（空格）人妻';
	@override String get fuzzySearchDesc => '顯示包含任一關鍵字的結果';
	@override String get selectCategory => '選擇分類';
	@override String get dataSource => '資料來源';
	@override String get selectSourceTooltip => '選擇漫畫來源';
	@override String get hasResults => '有結果';
	@override String get showErrors => '顯示錯誤';
	@override String resultCount({required Object count}) => '${count} 條';
	@override String get noResults => '無結果';
	@override String loadFailedForSource({required Object source}) => '${source} 載入失敗';
}

// Path: discover
class Translations$discover$zh_TW extends Translations$discover$zh_CN {
	Translations$discover$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '發現';
	@override String get search => '搜尋';
	@override String get settings => '設定';
	@override String get pluginManagement => '插件管理';
	@override String get customOrder => '自訂插件順序';
	@override String get resetOrder => '還原預設順序';
	@override String get noPlugins => '尚無可用插件，去插件商店安裝一個吧~';
	@override String get pluginStore => '插件商店';
	@override String get browseInstall => '瀏覽安裝';
	@override String get noPluginForSearch => '尚無可用插件，無法搜尋';
	@override String pluginInfoLoadFailed({required Object error}) => '插件資訊載入失敗： ${error}';
	@override String get pluginCapability => '插件功能';
	@override String get disabled => '已關閉';
	@override String get unnamed => '未命名';
	@override String pluginEnableFailed({required Object error}) => '插件啟用失敗： ${error}';
	@override String pluginCloseFailed({required Object error}) => '插件關閉失敗： ${error}';
	@override String pluginDebugLoadFailed({required Object error}) => '插件除錯載入失敗，已改用資料庫： ${error}';
}

// Path: searchResult
class Translations$searchResult$zh_TW extends Translations$searchResult$zh_CN {
	Translations$searchResult$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get enterPageNumber => '輸入頁碼';
	@override String get pleaseEnterNumber => '請輸入數字';
	@override String get returnToTop => '回到頂部';
	@override String get jumpToPage => '前往頁面';
	@override String get jump => '前往';
	@override String get retry => '點選重試';
	@override String get bookmarkAdd => '新增書籤';
	@override String get bookmarkPickBanner => '點選一個封面作為書籤位置（滑動已暫停）';
	@override String get bookmarkAdded => '書籤已新增';
	@override String get bookmarkPickNone => '請先點選一個封面';
	@override String get bookmarkPickNoResult => '目前沒有搜尋結果，無法新增書籤';
}

// Path: searchBookmark
class Translations$searchBookmark$zh_TW extends Translations$searchBookmark$zh_CN {
	Translations$searchBookmark$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '搜尋書籤';
	@override String get empty => '尚無搜尋書籤';
	@override String get emptyHint => '去搜尋結果頁面點右下角按鈕新增一個吧';
	@override String get filteredEmpty => '目前篩選條件下沒有書籤';
	@override String get filteredEmptyHint => '換個篩選條件試試，或去搜尋結果頁面新增';
	@override String get filter => '篩選';
	@override String get sort => '排序';
	@override String get source => '圖源';
	@override String get sortNewest => '最新在前';
	@override String get sortOldest => '最早在前';
	@override String get deselectAll => '取消全選';
	@override String jumped({required Object page}) => '已前往第 ${page} 頁';
	@override String anchorMissing({required Object page}) => '錨點不在該頁，已定位至第 ${page} 頁';
	@override String get probePages => '向後搜尋頁數';
	@override String get probePagesSubtitle => '前往後錨點不在本頁時，向後最多翻幾頁找（再向前找 1 頁）';
	@override String get deleted => '書籤已刪除';
}

// Path: comicList
class Translations$comicList$zh_TW extends Translations$comicList$zh_CN {
	Translations$comicList$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get defaultTitle => '漫畫清單';
	@override String get missingSource => '缺少插件來源，無法載入清單';
	@override String get reload => '重新載入';
	@override String get loadFailedRetry => '載入失敗，請重試。';
	@override String get nothingHere => '什麼都沒有';
	@override String get filter => '篩選';
	@override String get subCategory => '子分類';
	@override String levelCategory({required Object level}) => '第${level}級分類';
	@override String get missingListConfig => '缺少清單請求設定';
	@override String get missingFnPath => '清單請求缺少 fnPath';
	@override String get jumpToPage => '前往頁面';
	@override String currentPage({required Object page}) => '目前第 ${page} 頁';
	@override String get jumpPageHint => '輸入目標頁碼';
	@override String get invalidPageNumber => '請輸入大於 0 的頁碼';
}

// Path: comicEntry
class Translations$comicEntry$zh_TW extends Translations$comicEntry$zh_CN {
	Translations$comicEntry$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String updatedAt({required Object time}) => '更新： ${time}';
	@override String get finished => '完結';
	@override String get ongoing => '連載中';
	@override String likes({required Object count}) => '喜歡 ${count}';
	@override String views({required Object count}) => '瀏覽 ${count}';
	@override String get deleteFavorite => '刪除收藏';
	@override String deleteFavoriteConfirm({required Object title}) => '確定要刪除（${title}）的收藏紀錄嗎？';
	@override String get deleteHistory => '刪除瀏覽紀錄';
	@override String deleteHistoryConfirm({required Object title}) => '確定要刪除（${title}）的瀏覽紀錄嗎？';
	@override String get deleteDownload => '刪除下載紀錄';
	@override String deleteDownloadConfirm({required Object title}) => '確定要刪除（${title}）的下載紀錄及檔案嗎？';
	@override String get deleteFailed => '刪除失敗';
}

// Path: comicFollow
class Translations$comicFollow$zh_TW extends Translations$comicFollow$zh_CN {
	Translations$comicFollow$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '追蹤更新';
	@override String loadFailed({required Object result}) => '載入失敗：${result}';
	@override String get empty => '尚無追蹤更新漫畫';
	@override String get emptyHint => '在漫畫詳細資訊頁點選追蹤更新按鈕即可加入';
	@override String get unfollow => '取消追蹤更新';
	@override String unfollowConfirm({required Object title}) => '確定不再追蹤更新《${title}》嗎？';
	@override String get unfollowed => '已取消追蹤更新';
	@override String get all => '全部';
	@override String get unread => '有更新未讀';
	@override String get sort => '排序';
	@override String get lastRead => '最後閱讀';
	@override String get lastUpdate => '最近檢查';
	@override String checkTime({required Object time}) => '檢查時間：${time}';
	@override String get notRead => '尚未閱讀';
	@override String lastReadChapter({required Object chapter}) => '讀到：${chapter}';
	@override String latestChapter({required Object count, required Object chapter}) => '最新：${count} 話 / ${chapter}';
	@override String get noUnread => '尚無有更新未讀內容';
	@override String get showAll => '顯示全部';
	@override String get latestChapterFailed => '最新章節取得失敗';
	@override String newChapters({required Object diff, required Object total}) => '新增 ${diff} 話，共 ${total} 話';
	@override String newUnreadChapters({required Object diff, required Object total}) => '新增 ${diff} 話未閱讀，共 ${total} 話';
	@override String latestCount({required Object count}) => '最新 ${count} 話';
	@override String get fetchFailed => '取得失敗';
	@override String newChaptersShort({required Object diff}) => '新增 ${diff} 話';
	@override String newUnreadChaptersShort({required Object diff}) => '新增 ${diff} 話未閱讀';
	@override String get update => '更新';
	@override String get retry => '重試';
	@override String readProgress({required Object read, required Object total}) => '已看 ${read} / 共 ${total} 話';
	@override String readProgressUnknown({required Object total}) => '共 ${total} 話';
	@override String get updatedJustNow => '剛剛檢查';
	@override String updatedMinutesAgo({required Object minutes}) => '${minutes} 分鐘前檢查';
	@override String updatedHoursAgo({required Object hours}) => '${hours} 小時前檢查';
	@override String updatedDaysAgo({required Object days}) => '${days} 天前檢查';
	@override String get lastReadJustNow => '剛剛讀過';
	@override String lastReadMinutesAgo({required Object minutes}) => '${minutes} 分鐘前讀過';
	@override String lastReadHoursAgo({required Object hours}) => '${hours} 小時前讀過';
	@override String lastReadDaysAgo({required Object days}) => '${days} 天前讀過';
	@override String get checkFailedTapRetry => '檢查失敗，點選重試';
	@override String unreadCountBadge({required Object count}) => '${count} 話未讀';
	@override String get markAllReadHint => '全部標為已讀';
	@override String get markAllReadDone => '已全部標為已讀';
	@override String get updateChannelName => '漫畫更新提醒';
	@override String get updateChannelDesc => '追蹤更新漫畫檢查到新章節時推播';
	@override String get updateTitle => '追蹤的漫畫有更新';
	@override String get updatedComicsSingle => '有 1 部漫畫更新';
	@override String updatedComicsMultiple({required Object count}) => '有 ${count} 部漫畫更新';
}

// Path: searchSubscription
class Translations$searchSubscription$zh_TW extends Translations$searchSubscription$zh_CN {
	Translations$searchSubscription$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '搜尋訂閱';
	@override String get comicFollowTab => '漫畫追蹤更新';
	@override String loadFailed({required Object result}) => '載入失敗：${result}';
	@override String get empty => '尚無搜尋訂閱';
	@override String get emptyHint => '在搜尋結果頁面開啟右下角選單，選擇「訂閱此搜尋」即可加入';
	@override String get all => '全部';
	@override String get unread => '有更新未讀';
	@override String get noUnread => '尚無已更新未讀訂閱';
	@override String get showAll => '顯示全部';
	@override String get sortRecentCheck => '最近檢查';
	@override String get sortRecentUpdate => '最近更新';
	@override String get sortSubscribed => '訂閱時間';
	@override String checkTime({required Object time}) => '檢查時間：${time}';
	@override String get neverChecked => '尚未檢查';
	@override String get refreshHint => '重新整理檢查';
	@override String get checkDone => '已檢查，尚無更新';
	@override String get markAllReadHint => '全部標為已讀';
	@override String get markAllReadDone => '已全部標為已讀';
	@override String get checkFailedTapRetry => '檢查失敗，點選重試';
	@override String get retry => '重試';
	@override String get updatedBadge => '有更新';
	@override String get updateBadge => '更新';
	@override String unreadCountBadge({required Object count}) => '新增 ${count} 話';
	@override String get chapterUnit => '話';
	@override String get checkedJustNow => '剛剛檢查';
	@override String checkedMinutesAgo({required Object minutes}) => '${minutes} 分鐘前檢查';
	@override String checkedHoursAgo({required Object hours}) => '${hours} 小時前檢查';
	@override String checkedDaysAgo({required Object days}) => '${days} 天前檢查';
	@override String get deleteHint => '刪除訂閱';
	@override String deleteConfirm({required Object title}) => '確定不再訂閱「${title}」嗎？';
	@override String get deleted => '已取消訂閱';
	@override String get subscribe => '訂閱此搜尋';
	@override String get unsubscribe => '取消訂閱';
	@override String get subscribeSuccess => '已訂閱此搜尋';
	@override String get subscribeEmptyPage => '第 1 頁沒有可訂閱的漫畫，請先調整篩選條件';
	@override String get subscribeNoSource => '目前搜尋缺少圖源，無法訂閱';
	@override String subscribeFailed({required Object error}) => '訂閱失敗：${error}';
	@override String get subscribeLoadingDetail => '正在取得章節資訊…';
	@override String get subscribeDetailFallback => '章節資訊取得失敗，已以 0 話訂閱';
	@override String get sortReminderTitle => '訂閱前請確認排序';
	@override String get sortReminderBody => '如果該圖源支援排序，請先把排序切換為「依時間由新到舊」。否則最新內容不一定排在第 1 頁，就檢查不到更新。';
	@override String sortReminderCountdownHint({required Object seconds}) => '請仔細閱讀（${seconds} 秒後可確認）';
	@override String sortReminderCountdownLabel({required Object seconds}) => '${seconds} s';
	@override String get updateChannelName => '搜尋訂閱更新';
	@override String get updateChannelDesc => '搜尋訂閱檢查到新內容時推播';
	@override String get updateTitle => '搜尋訂閱有更新';
	@override String get updatedSingle => '有 1 個搜尋訂閱更新';
	@override String updatedMultiple({required Object count}) => '有 ${count} 個搜尋訂閱更新';
}

// Path: changelog
class Translations$changelog$zh_TW extends Translations$changelog$zh_CN {
	Translations$changelog$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '更新紀錄';
	@override String get loadFailed => '載入失敗';
	@override String loadFailedWithError({required Object error}) => '載入失敗： ${error}';
	@override String cannotOpenLink({required Object url}) => '無法開啟連結： ${url}';
	@override String get checkNetwork => '載入失敗，請檢查網路';
	@override String get retry => '重試';
	@override String get empty => '尚無更新紀錄';
	@override String publishedAt({required Object date}) => '發布於 ${date}';
	@override String get viewInBrowser => '在瀏覽器中檢視';
	@override String get attachments => '下載附件';
}

// Path: webview
class Translations$webview$zh_TW extends Translations$webview$zh_CN {
	Translations$webview$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '網頁';
	@override String cannotOpenLink({required Object uri}) => '無法開啟連結： ${uri}';
	@override String get invalidLink => '連結無效，無法開啟網頁';
	@override String get emptyLink => '（空連結）';
	@override String get loadFailed => '網頁載入失敗';
	@override String get retry => '重試';
	@override String get openInExternalBrowser => '外部瀏覽器開啟';
	@override String get windowClosed => 'WebView 視窗已關閉';
	@override String get openedInExternalWindow => '網頁已在獨立視窗中開啟';
	@override String get back => '返回';
	@override String get closeWindow => '關閉 WebView 視窗';
	@override String loadError({required Object error}) => '載入失敗（${error}）';
	@override String httpErrorStatus({required Object statusCode}) => '伺服器回傳異常狀態碼：${statusCode}';
}

// Path: oldRanking
class Translations$oldRanking$zh_TW extends Translations$oldRanking$zh_CN {
	Translations$oldRanking$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get bikaRanking => '嗶咔排行榜';
	@override String get jmRanking => '禁漫排行榜';
	@override String get switchSource => '切換';
}

// Path: login
class Translations$login$zh_TW extends Translations$login$zh_CN {
	Translations$login$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '登入';
	@override String get missingPluginId => '缺少插件 ID，無法開啟登入頁面';
	@override String loadConfigFailed({required Object error}) => '登入設定載入失敗： ${error}';
	@override String get insufficientFields => '插件回傳的登入欄位不足';
	@override String get invalidCredentials => '使用者名稱或密碼錯誤，請重新輸入';
	@override String get configNotReady => '登入設定尚未準備好，請稍後重試';
	@override String get loggingIn => '正在登入，請稍候...';
	@override String get loginSuccess => '登入成功';
	@override String get loginFailed => '登入失敗';
	@override String get loginButton => '登入';
	@override String get retry => '重試';
	@override String requiredFieldEmpty({required Object label}) => '請填寫 ${label}';
	@override String get loginNotSupported => '該插件尚未支援新版登入頁面，請前往插件設定填寫帳號資訊';
	@override String get captchaTapToRefresh => '看不清？點選重新整理';
	@override String get captchaLoading => '驗證碼載入中...';
	@override String get captchaLoadFailed => '驗證碼載入失敗，點選重試';
	@override String get sliderTitle => '請完成拼圖驗證';
	@override String get sliderHint => '按住滑桿，拖曳完成拼圖';
	@override String get sliderLoading => '驗證題目載入中...';
	@override String get sliderLoadFailed => '驗證題目載入失敗，點選重試';
	@override String get sliderVerifying => '驗證中...';
	@override String get sliderFailed => '驗證失敗，請重試';
}

// Path: fontSetting
class Translations$fontSetting$zh_TW extends Translations$fontSetting$zh_CN {
	Translations$fontSetting$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '字型設定';
	@override String get clear => '清除';
	@override String get hint => '依字重分別選擇字型檔案。';
	@override String get loadFailed => '字型載入失敗';
	@override String get cleared => '已清除';
	@override String get saved => '已儲存';
	@override String get allCleared => '已清除';
	@override String get noFileSelected => '未選擇檔案';
	@override String get clearFile => '清除';
	@override String get selectFile => '選擇檔案';
	@override String get sampleText => 'Innovation in China 中國智造，慧及全球 0123456789';
}

// Path: download
class Translations$download$zh_TW extends Translations$download$zh_CN {
	Translations$download$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '下載任務';
	@override String get startDownload => '開始下載';
	@override String get selectChaptersPrompt => '請選擇要下載的章節';
	@override String get taskStarted => '下載任務已啟動';
	@override String taskStartFailed({required Object error}) => '下載任務啟動失敗，${error}';
	@override String get queue => '下載佇列';
	@override String get noCompletedTasks => '尚無已完成任務';
	@override String get sortComicName => '漫畫名稱';
	@override String get clearCompletedConfirm => '確定清除所有已完成的下載任務紀錄嗎？不會刪除書架中的漫畫或已下載的圖片。';
	@override String get completedCleared => '已清除已完成紀錄';
	@override String get historyDisabledHint => '已關閉保留下載紀錄，任務完成後將自動清除';
	@override String get removeGroupRecords => '移除該漫畫的紀錄';
	@override String get noTasks => '尚無下載任務';
	@override String get downloading => '正在下載';
	@override String pending({required Object count}) => '等待中 (${count})';
	@override String selectedChapters({required Object count}) => '已選擇 ${count} 章';
	@override String get taskDeleted => '已刪除任務';
	@override String get deleteLastChapterContent => '刪除目前章節後，會刪除下載紀錄，確定要刪除嗎？';
	@override String get cancelTask => '取消任務';
	@override String cancelTaskConfirm({required Object comicName}) => '確定要取消下載 ${comicName} 嗎？';
	@override String get cancelDownload => '取消下載';
	@override String get cancelAll => '取消全部';
	@override String cancelAllConfirm({required Object count}) => '確定要取消全部 ${count} 個下載任務嗎？已完成的章節不會被刪除。';
	@override String get cancelGroup => '取消該漫畫的全部任務';
	@override String cancelGroupConfirm({required Object comicName, required Object count}) => '確定要取消 ${comicName} 的全部 ${count} 個下載任務嗎？已完成的章節不會被刪除。';
	@override String cancelSelectedConfirm({required Object count}) => '確定要取消下載已選取的 ${count} 個章節嗎？';
	@override String get tasksCancelled => '已取消下載任務';
	@override String get paused => '已暫停';
	@override String get completed => '已完成';
	@override String get failed => '失敗';
	@override String get startAll => '全部開始';
	@override String get pauseAll => '全部暫停';
	@override String get clearCompleted => '清除已完成';
	@override String get statusFetchingComicInfo => '取得漫畫資訊中...';
	@override String get statusDownloadingCover => '下載封面中...';
	@override String get statusFetchingChapterInfo => '取得章節資訊中...';
	@override String statusFetchingChapterInfoProgress({required Object completed, required Object total, required Object percent}) => '取得章節資訊中... (${completed}/${total}, ${percent}%)';
	@override String statusDownloadProgress({required Object percent}) => '目前章節下載進度： ${percent}%';
	@override String get statusDownloadProgressComplete => '目前章節下載進度： 100%';
	@override String statusComicProgress({required Object completedChapters, required Object totalChapters, required Object currentChapterCompletedImages, required Object currentChapterTotalImages}) => '漫畫進度： ${completedChapters}/${totalChapters} 章，目前章節： ${currentChapterCompletedImages}/${currentChapterTotalImages} 頁';
	@override String statusComicProgressChaptersOnly({required Object completedChapters, required Object totalChapters}) => '漫畫進度： ${completedChapters}/${totalChapters} 章';
	@override String get statusStartDownload => '開始下載...';
	@override String get statusWaiting => '等待中';
	@override String get statusCancelling => '取消中...';
	@override String toastDownloadComplete({required Object comicName}) => '${comicName} 下載完成';
	@override String toastDownloadFailed({required Object comicName, required Object error}) => '${comicName} 下載失敗 ${error}';
	@override String toastTaskAlreadyExists({required Object comicName}) => '${comicName} 任務已存在';
	@override String get downloadChapters => '下載章節';
	@override String get batteryOptimizationHintTitle => '確保背景下載正常';
	@override String get batteryOptimizationHintBody => '部分 Android 系統會在鎖定螢幕或切換至背景後限制連網，導致下載暫停。\n\n為了確保背景下載正常，建議在系統設定中關閉本 App 的電池最佳化（或設為「無限制／不受限制」），並允許自動啟動和背景執行。不同品牌入口不同，可在設定中搜尋「電池最佳化」「自動啟動」或「背景執行」；找不到時也可以搜尋對應品牌的操作步驟或詢問 AI。';
	@override String downloadedProgress({required Object done, required Object total}) => '已下載 ${done} / ${total}';
	@override String get allDownloaded => '全部章節已下載';
	@override String get noDownloadableChapters => '沒有可下載的章節';
	@override String get downloadNotAllowed => '該漫畫不支援下載';
	@override String get orderAscending => '正序';
	@override String get orderDescending => '倒序';
	@override String get chapterDownloading => '下載中';
	@override String get chapterQueued => '佇列中';
	@override String get chapterFailed => '失敗';
	@override String get chapterDownloaded => '已下載';
	@override String nextWithCount({required Object count}) => '下一步 (${count})';
	@override String get selectTargetFolder => '選擇下載資料夾';
	@override String get fetchingComicDetail => '取得漫畫資訊中...';
	@override String batchQueued({required Object count}) => '已加入 ${count} 部漫畫的下載佇列';
	@override String taskQueued({required Object count}) => '已加入 ${count} 章的下載佇列';
	@override String get selectGroup => '全選此分組';
	@override String get deselectGroup => '取消選取此分組';
	@override String groupChapterCount({required Object count}) => '共 ${count} 章';
	@override String groupFailedCount({required Object count}) => '失敗 ${count}';
	@override String get notificationCompleteTitle => '下載完成';
	@override String get notificationFailedTitle => '下載失敗';
}

// Path: foregroundTask
class Translations$foregroundTask$zh_TW extends Translations$foregroundTask$zh_CN {
	Translations$foregroundTask$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get channelName => '前景任務';
	@override String get channelDescription => '用於下載保持運作與背景保持運作，保持 App在背景繼續執行';
	@override String get waitingForTask => '等待下載任務中...';
	@override String get keepAliveRunning => '正在保持背景執行';
	@override String get cancel => '取消';
	@override String get notificationPermissionRequired => '需要通知權限來啟動前景任務，請在系統彈出視窗中允許通知權限';
	@override String get cannotStartWithoutPermission => '無法啟動前景任務：請先在系統設定中開啟通知權限';
	@override String startFailed({required Object error}) => '前景服務啟動失敗： ${error}';
}

// Path: notification
class Translations$notification$zh_TW extends Translations$notification$zh_CN {
	Translations$notification$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get permissionRequired => '請開啟通知權限';
	@override String get macPermissionRequired => '請在系統設定中開啟通知權限';
}

// Path: web
class Translations$web$zh_TW extends Translations$web$zh_CN {
	Translations$web$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get nativeOnly => '目前平台不支援';
	@override String nativeOnlyMessage({required Object feature}) => '${feature} 僅在原生 App 提供，網頁版不提供此功能';
	@override String get localFileUnsupported => '瀏覽器無法存取本機檔案系統';
}

// Path: update
class Translations$update$zh_TW extends Translations$update$zh_CN {
	Translations$update$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get newVersion => '發現新版本';
	@override String get snoozeWeek => '一週內不再提醒';
	@override String get snoozeWeekSuccess => '已設定：一週內不再提醒';
	@override String get goToGitHub => '前往 GitHub';
	@override String get downloadInstall => '下載安裝';
	@override String get apkDownloadFailed => '下載失敗，請稍後再試！';
	@override String get installPermissionRequired => '請授予安裝 App 權限！';
	@override String get unknownArch => '未知';
}

// Path: dialog
class Translations$dialog$zh_TW extends Translations$dialog$zh_CN {
	Translations$dialog$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get hideOrClose => '隱藏至系統匣或關閉程式';
	@override String get rememberChoice => '記住我的選擇';
}

/// The flat map containing all translations for locale <zh-TW>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZhTw {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => 'Breeze',
			'database.incompatible' => '資料庫不相容，請使用更新版本的軟體',
			'common.ok' => '確定',
			'common.cancel' => '取消',
			'common.save' => '儲存',
			'common.delete' => '刪除',
			'common.edit' => '編輯',
			'common.rename' => '重新命名',
			'common.add' => '新增',
			'common.create' => '新增',
			'common.refresh' => '重新整理',
			'common.loading' => '載入中...',
			'common.loadingFailed' => '載入失敗',
			'common.retry' => '重試',
			'common.reload' => '重新載入',
			'common.confirm' => '確認',
			'common.close' => '關閉',
			'common.back' => '返回',
			'common.help' => '說明',
			'common.gotIt' => '知道了',
			'common.underConstruction' => '施工中',
			'common.comingSoon' => '還在寫、還在寫',
			'common.root' => '根目錄',
			'common.remove' => '移除',
			'common.overwrite' => '覆蓋',
			'common.cancelled' => '已取消',
			'common.search' => '搜尋',
			'common.clear' => '清除',
			'common.copy' => '複製',
			'common.paste' => '貼上',
			'common.share' => '分享',
			'common.open' => '開啟',
			'common.download' => '下載',
			'common.upload' => '上傳',
			'common.import' => '匯入',
			'common.export' => '匯出',
			'common.success' => '成功',
			'common.failed' => '失敗',
			'common.error' => '錯誤',
			'common.warning' => '警告',
			'common.info' => '提示',
			'common.unknown' => '未知',
			'common.empty' => '尚無資料',
			'common.all' => '全部',
			'common.none' => '無',
			'common.default_' => '預設',
			'common.custom' => '自訂',
			'common.enabled' => '已開啟',
			'common.disabled' => '已關閉',
			'common.followSystem' => '跟隨系統',
			'common.lightMode' => '淺色模式',
			'common.darkMode' => '深色模式',
			'common.system' => '系統',
			'common.apply' => '套用',
			'common.reset' => '重設',
			'common.next' => '下一步',
			'common.previous' => '上一步',
			'common.done' => '完成',
			'common.select' => '選擇',
			'common.selected' => '已選擇',
			'common.deselect' => '取消選擇',
			'common.selectAll' => '全選',
			'common.selectedCount' => ({required Object count}) => '已選 ${count} 項',
			'common.yes' => '是',
			'common.no' => '否',
			'common.on' => '開',
			'common.off' => '關',
			'common.more' => '更多',
			'common.detail' => '詳細資訊',
			'common.settingSaved' => '設定已儲存',
			'common.restartToTakeEffect' => '設定成功，重新啟動後生效',
			'error.generic' => '出錯了',
			'error.network' => '網路錯誤',
			'error.downloadFailed' => '下載失敗',
			'error.importFailed' => ({required Object error}) => '匯入失敗： ${error}',
			'error.loadFailed' => '載入失敗',
			'error.saveFailed' => '儲存失敗',
			'error.permissionDenied' => '權限被拒絕',
			'error.notFound' => '找不到',
			'error.unsupportedPlatform' => '目前平台不支援此功能',
			'error.missingPluginSource' => ({required Object action}) => '缺少插件來源，無法${action}',
			'error.operationFailed' => '操作失敗',
			'error.executionFailed' => '執行失敗',
			'navigation.home' => '首頁',
			'navigation.rank' => '排行榜',
			'navigation.bookshelf' => '書架',
			'navigation.discover' => '發現',
			'navigation.more' => '更多',
			'navigation.syncSuccess' => '同步成功！',
			'navigation.autoSyncSuccess' => '自動同步成功！',
			'navigation.syncFailed' => '同步失敗',
			'navigation.autoSyncFailed' => '自動同步失敗',
			'navigation.syncFailedMessage' => ({required Object error}) => '請檢查網路連線或稍後再試。\n${error}',
			'navigation.loginExpired' => '登入過期，請重新登入',
			'navigation.needLoginTitle' => '需要登入',
			'navigation.goLogin' => '去登入',
			'settings.title' => '設定',
			'settings.globalTitle' => '設定',
			'settings.sectionDisplayAndReading' => '顯示與閱讀',
			'settings.sectionGeneralAndNetwork' => '一般與網路',
			'settings.sectionDataAndStorage' => '資料與儲存',
			'settings.sectionRemoteDownload' => '遠端下載與執行模式',
			'settings.sectionAdvanced' => '高階選項',
			'settings.appearance' => '外觀與顯示',
			'settings.theme' => '主題模式',
			'settings.themeSubtitle' => '選擇明暗主題的切換方式',
			'settings.themeColor' => '主題顏色',
			'settings.themeColorSubtitle' => '選擇主色，統一 App 視覺',
			'settings.language' => '語言',
			'settings.languageSubtitle' => '切換 App顯示語言',
			'settings.followSystemLanguage' => '跟隨系統',
			'settings.languageZhCn' => '簡體中文 (zh_CN)',
			'settings.languageZhTw' => '繁體中文 (zh_TW)',
			'settings.languageEnUs' => 'English (en_US)',
			'settings.languageChangedRestartHint' => '語言設定已儲存，重新啟動 App後全部生效',
			'settings.dynamicColor' => '動態色彩',
			'settings.dynamicColorSubtitle' => '開啟後自動擷取內容主色',
			'settings.fontSettings' => '字型設定',
			'settings.fontSettingsSubtitle' => '自訂顯示字型',
			'settings.amoled' => '純黑模式',
			'settings.amoledSubtitle' => '開啟後使用純黑背景，適配 AMOLED',
			'settings.notchAdaptation' => '異形螢幕適配',
			'settings.notchAdaptationSubtitle' => '開啟後預留安全區域，避免內容被遮擋',
			'settings.showPluginHome' => '顯示插件首頁',
			'settings.showPluginHomeSubtitle' => '關閉後隱藏底部導覽的首頁分頁',
			'settings.showPluginCloudFavorite' => '顯示雲端收藏',
			'settings.showPluginCloudFavoriteSubtitle' => '關閉後隱藏底部導覽的雲端收藏分頁',
			'settings.useLegacyNavigationBar' => '使用舊版底部導覽列',
			'settings.useLegacyNavigationBarSubtitle' => '開啟後還原原有的貼底導覽列樣式',
			'settings.showSearchBookmark' => '顯示搜尋書籤',
			'settings.showSearchBookmarkSubtitle' => '關閉後隱藏「更多」頁面搜尋書籤入口與搜尋結果頁面新增按鈕',
			'settings.showSearchSubscription' => '顯示搜尋訂閱',
			'settings.showSearchSubscriptionSubtitle' => '關閉後隱藏追蹤更新頁面搜尋訂閱分頁與搜尋結果頁面訂閱入口，並停止更新檢查',
			'settings.showScrollbar' => '顯示捲軸',
			'settings.showScrollbarSubtitle' => '桌面版預設開啟，行動版預設關閉',
			'settings.alwaysShowScrollbar' => '捲軸常駐',
			'settings.alwaysShowScrollbarSubtitle' => '開啟後捲軸不會在停止捲動時自動隱藏',
			'settings.contentAndNetwork' => '內容與網路',
			'settings.content' => '內容',
			'settings.network' => '網路',
			'settings.maskedKeywords' => '封鎖關鍵字',
			'settings.maskedKeywordsSubtitle' => '新增關鍵字，過濾不想看到的內容（僅在搜尋時生效）',
			'settings.maskedKeywordsEmpty' => '尚無封鎖字詞',
			'settings.maskedKeywordsInputHint' => '輸入新關鍵字...',
			'settings.maskedCommentKeywords' => '留言封鎖字詞',
			'settings.maskedCommentKeywordsSubtitle' => '新增關鍵字，封鎖包含這些關鍵字的留言（含巢狀留言）',
			'settings.maskedCommentKeywordsEmpty' => '尚無留言封鎖字詞',
			'settings.maskedCommentKeywordsInputHint' => '輸入要封鎖的關鍵字...',
			'settings.chineseConvert' => '簡繁轉換',
			'settings.chineseConvertSubtitle' => '將漫畫標題、簡介、章節、留言等轉換為簡體或繁體',
			'settings.chineseConvertOff' => '關閉',
			'settings.chineseConvertSimplified' => '簡體中文',
			'settings.chineseConvertTraditional' => '繁體中文',
			'settings.proxy' => '代理',
			'settings.proxySubtitle' => '設定代理位址',
			'settings.proxyEnabledSubtitle' => '開啟後網路請求將經過代理',
			'settings.proxyAddress' => '代理位址',
			'settings.proxyHint' => '請輸入代理位址（HTTP / SOCKS5）',
			'settings.proxyCurrent' => ({required Object currentProxy}) => '目前代理：${currentProxy}',
			'settings.proxyType' => '代理型別',
			'settings.proxyTypeSubtitle' => '選擇代理協定',
			'settings.proxyTypeHttp' => 'HTTP',
			'settings.proxyTypeSocks5' => 'SOCKS5',
			'settings.doh' => 'DNS over HTTPS',
			'settings.dohEnabledSubtitle' => '開啟後使用 DoH 解析網域',
			'settings.dohProviders' => 'DoH 端點',
			'settings.dohProviderCount' => ({required Object count}) => '已啟用 · ${count} 個端點',
			'settings.dohEmpty' => '尚未設定 DoH 端點',
			'settings.dohAdd' => '新增 DoH 端點',
			'settings.dohAddHint' => 'https://doh.pub/dns-query',
			'settings.dohIpHint' => '建議使用 IP 形式的位址以繞過 DNS 污染，例如 https://1.12.12.12/dns-query',
			'settings.dohInvalidUrl' => '請輸入以 https:// 開頭的完整位址',
			'settings.dohReset' => '還原預設端點',
			'settings.dohNote' => 'DoH 用於防止 DNS 污染；可新增多個端點，自動使用最先回傳的有效結果。',
			'settings.blockPrivateNetwork' => '內網攔截',
			'settings.blockPrivateNetworkSubtitle' => '攔截指向內網 / 保留位址範圍的請求（含網域前置的 IP 直連）；預設關閉',
			'settings.updateAccelerate' => '更新下載加速',
			'settings.updateAccelerateSubtitle' => '開啟後優先使用代理加速 GitHub 更新連結',
			'settings.retryDownloadUntilSuccess' => '下載失敗後持續重試',
			'settings.retryDownloadUntilSuccessSubtitle' => '下載失敗時持續重試直到成功；回傳 404 或空資料時停止重試',
			'settings.keepDownloadHistory' => '保留下載紀錄',
			'settings.keepDownloadHistorySubtitle' => '下載完成後保留任務紀錄；關閉後自動清除，不影響已下載的漫畫',
			'settings.serverUrl' => '伺服器位址',
			'settings.serverUrlSubtitle' => 'breeze-server 的 HTTP 位址，留空表示不使用遠端下載',
			'settings.serverUrlHint' => 'http://192.168.1.10:8080',
			'settings.serverUrlInvalid' => '位址無效，請填寫 IP 或網域',
			'settings.serverUrlTest' => '測試連線',
			'settings.serverUrlTesting' => '正在連接伺服器…',
			'settings.serverUrlTestSuccess' => ({required Object version, required Object schemaVersion}) => '連線成功：v${version}（schema ${schemaVersion}）',
			'settings.serverUrlTestFailed' => ({required Object error}) => '連線失敗：${error}',
			'settings.serverUrlEmpty' => '請先填寫伺服器位址',
			'settings.serverConnectTitle' => '連接 breeze-server',
			'settings.serverConnectSubtitle' => '網頁版沒有本機資料庫與插件執行環境，書架、插件執行與下載都在 breeze-server 上完成。填入伺服器位址後開始使用。',
			'settings.serverConnectAction' => '連接',
			'settings.downloadTarget' => '下載位置',
			'settings.downloadTargetSubtitle' => '在本機下載；下載至伺服器需要先設定伺服器位址',
			'settings.downloadTargetLocal' => '本機下載',
			'settings.downloadTargetServer' => '下載至伺服器',
			'settings.downloadTargetNeedServer' => '請先設定伺服器位址，再選擇下載至伺服器',
			'settings.sync' => '同步',
			'settings.syncConfig' => '同步設定',
			'settings.syncConfigSubtitle' => '進入頁面，設定位址與驗證資訊',
			'settings.syncService' => '同步服務',
			'settings.syncServiceSubtitle' => '選擇服務，統一管理同步方式',
			'settings.syncServiceNone' => '不啟用',
			'settings.syncServiceWebdav' => 'WebDAV',
			'settings.syncServiceS3' => 'S3',
			'settings.autoSync' => '自動同步',
			'settings.autoSyncSubtitle' => '開啟後在背景定期同步設定',
			'settings.syncInterval' => '同步間隔',
			'settings.syncIntervalSubtitle' => '自動同步的執行間隔，預設 5 分鐘',
			'settings.syncIntervalValue' => '間隔值',
			'settings.syncIntervalUnitLabel' => '單位',
			'settings.syncIntervalUnitSecond' => '秒',
			'settings.syncIntervalUnitMinute' => '分鐘',
			'settings.syncIntervalUnitHour' => '小時',
			'settings.syncIntervalInvalid' => '請輸入大於 0 的整數',
			'settings.syncNotify' => '自動同步通知',
			'settings.syncNotifySubtitle' => '開啟後在同步開始與完成時提醒',
			'settings.syncSettings' => '同步設定',
			'settings.syncSettingsSubtitle' => '開啟後依各設定項目的修改時間同步',
			'settings.customEncryptionKey' => '自訂同步金鑰',
			'settings.customEncryptionKeyDefault' => '未設定，使用預設金鑰',
			'settings.customEncryptionKeySet' => '已設定',
			'settings.customEncryptionKeySubtitle' => '所有裝置必須使用相同金鑰，至少 8 個字元且不可包含空白字元；留空使用預設金鑰以相容舊資料，修改後需手動上傳覆蓋雲端',
			'settings.customEncryptionKeyHint' => '輸入同步金鑰，留空使用預設金鑰',
			'settings.customEncryptionKeyChanged' => '同步金鑰已更新',
			'settings.customEncryptionKeyTooShort' => ({required Object min}) => '同步金鑰至少需要 ${min} 位',
			'settings.customEncryptionKeyNoSpaces' => '同步金鑰不可包含空白字元',
			'settings.syncKeyErrorTitle' => '金鑰錯誤',
			'settings.syncKeyErrorCannotDecrypt' => '目前金鑰無法解密雲端資料，請在同步設定中檢查自訂同步金鑰',
			'settings.syncKeyOverwriteConfirm' => '目前金鑰無法解密雲端資料。繼續上傳會用本機資料覆蓋雲端，遠端舊資料將無法還原。要繼續嗎？',
			'settings.syncKeyContinueUpload' => '繼續上傳',
			'settings.syncPlugins' => '同步插件',
			'settings.syncPluginsSubtitle' => '開啟後同步插件設定與安裝狀態',
			'settings.manualSyncSection' => '手動同步',
			'settings.uploadToCloud' => '上傳到雲端',
			'settings.uploadToCloudSubtitle' => '漫畫以本機覆蓋雲端；設定與插件依各項目的修改時間同步',
			'settings.downloadFromCloud' => '從雲端同步到本機',
			'settings.downloadFromCloudSubtitle' => '漫畫合併到本機；設定與插件依各項目的修改時間同步',
			'settings.manualUpload' => '立即上傳',
			'settings.manualDownload' => '立即同步',
			'settings.manualUploadSuccess' => '已上傳到雲端',
			'settings.manualDownloadSuccess' => '已從雲端同步到本機',
			'settings.manualDownloadNoComicData' => '雲端還沒有可用的漫畫資料（尚未上傳或資料不完整）',
			'settings.manualSyncFailed' => '手動同步失敗',
			'settings.appBehavior' => 'App行為',
			'settings.splashPage' => '啟始頁面',
			'settings.splashPageSubtitle' => '選擇啟始頁面，開啟 App 直接前往目標',
			'settings.desktopCloseBehavior' => '關閉行為',
			'settings.desktopCloseBehaviorSubtitle' => '選擇點選關閉按鈕時的行為',
			'settings.desktopCloseAsk' => '詢問',
			'settings.desktopCloseHide' => '隱藏至系統匣',
			'settings.desktopCloseClose' => '直接關閉',
			'settings.showMainWindow' => '顯示主視窗',
			'settings.exitApp' => '退出',
			'settings.appLock' => 'App鎖',
			'settings.appLockSubtitle' => '開啟後進入 App需要驗證',
			'settings.autoFollowOnCollect' => '收藏自動追蹤更新',
			'settings.autoFollowOnCollectSubtitle' => '開啟後收藏漫畫時將自動加入追蹤更新清單',
			'settings.autoCloudCollectOnLocalFavorite' => '本機收藏自動雲端收藏',
			'settings.autoCloudCollectOnLocalFavoriteSubtitle' => '開啟後本機收藏成功、且雲端未收藏時自動觸發一次雲端收藏',
			'settings.leftHandMode' => '左手操作最佳化',
			'settings.leftHandModeSubtitle' => '開啟後將浮動按鈕等操作按鈕移到螢幕左側',
			'settings.clickCoverToStartReading' => '點選封面開始閱讀',
			'settings.clickCoverToStartReadingSubtitle' => '在漫畫詳細資訊頁點選封面直接開始閱讀',
			'settings.androidKeepAlive' => '背景保持運作',
			'settings.androidKeepAliveSubtitle' => '開啟後透過前景服務儘量保持 App在背景執行，會顯示常駐通知',
			'settings.iosBackgroundKeepAlive' => 'iOS 背景保持運作（實驗性）',
			'settings.iosBackgroundKeepAliveSubtitle' => '迴圈播放無聲音訊以保持下載繼續；耗電增加，來電或系統中斷可能使其失效',
			'settings.iosBackgroundKeepAliveWarningTitle' => '開啟實驗性背景保持運作？',
			'settings.iosBackgroundKeepAliveWarningBody' => 'App 會在背景循環播放無聲音訊來維持插件下載。這會增加耗電，來電、Siri 或系統中斷可能導致保持運作失效。',
			'settings.iosBackgroundKeepAliveWarningConfirm' => '仍然開啟',
			'settings.backPressExit' => '返回鍵退出',
			'settings.backPressExitSubtitle' => '開啟後在首頁按返回鍵將退出 App，關閉則僅返回首頁',
			'settings.bookshelf' => '書架設定',
			'settings.bookshelfSubtitle' => '書架首頁 · 記住排序',
			'settings.bookshelfHomePage' => '書架首頁',
			'settings.bookshelfHomePageSubtitle' => '選擇書架預設顯示的分頁',
			'settings.bookshelfRememberFavoriteSort' => '記住收藏排序',
			'settings.bookshelfRememberFavoriteSortSubtitle' => '開啟後，收藏頁會記住你最後一次選擇的排序',
			'settings.bookshelfRememberHistorySort' => '記住紀錄排序',
			'settings.bookshelfRememberHistorySortSubtitle' => '開啟後，歷史頁會記住你最後一次選擇的排序',
			'settings.bookshelfRememberDownloadSort' => '記住下載排序',
			'settings.bookshelfRememberDownloadSortSubtitle' => '開啟後，下載頁會記住你最後一次選擇的排序',
			'settings.detailLayout' => '詳細資訊版面',
			'settings.detailLayoutSubtitle' => '開啟後漫畫清單顯示為橫排詳細資訊樣式，含作者與分類資訊',
			'settings.showFavoriteBadge' => '封面收藏標記',
			'settings.showFavoriteBadgeSubtitle' => '在已收藏漫畫的封面左上角顯示星號標記',
			'settings.reverseChapters' => '章節倒序',
			'settings.reverseChaptersSubtitle' => '開啟後漫畫詳細資訊頁章節預設倒序顯示',
			'settings.comicDetail' => '漫畫詳細資訊頁',
			'settings.comicDetailSubtitle' => '自訂功能按鈕等詳細資訊頁顯示樣式',
			'settings.comicDetailActions' => '功能按鈕',
			'settings.comicDetailShowLike' => '按讚',
			'settings.comicDetailShowLikeSubtitle' => '在功能按鈕區顯示按讚按鈕',
			'settings.comicDetailShowComment' => '留言',
			'settings.comicDetailShowCommentSubtitle' => '在功能按鈕區顯示留言按鈕',
			'settings.comicDetailShowLocalCollect' => '本機收藏',
			'settings.comicDetailShowLocalCollectSubtitle' => '在功能按鈕區顯示本機收藏按鈕',
			'settings.comicDetailShowCloudCollect' => '雲端收藏',
			'settings.comicDetailShowCloudCollectSubtitle' => '在功能按鈕區顯示雲端收藏按鈕',
			'settings.storage' => '儲存',
			'settings.cache' => '快取',
			'settings.clearCache' => '清除快取',
			'settings.clearCacheConfirm' => '確定要清除所有快取檔案嗎？此操作無法復原。',
			'settings.calculatingCache' => '計算中...',
			'settings.calculateCacheFailed' => '計算失敗',
			'settings.dataBackup' => '資料匯入/匯出',
			'settings.dataBackupSubtitle' => '備份或還原 App資料與下載的漫畫',
			'settings.includeDownloaded' => '包含下載的漫畫',
			'settings.exportData' => '匯出資料',
			'settings.importData' => '匯入資料',
			'settings.customExportPath' => '自訂匯出路徑',
			'settings.imageProcessing' => '圖片處理',
			'settings.realSr' => '圖片超解析度（實驗性）',
			'settings.realSrSubtitle' => '試驗性功能，可能不穩定',
			'settings.eink' => '電子墨水螢幕',
			'settings.einkSubtitle' => '翻頁動畫 · 全螢幕重新整理 · 載入',
			'settings.einkPageTitle' => '電子墨水螢幕適配',
			'settings.einkDetected' => '已識別為電子墨水螢幕裝置',
			'settings.einkNotDetected' => '未識別到電子墨水螢幕裝置，可手動開啟',
			'settings.einkEnabled' => '啟用電子墨水螢幕模式',
			'settings.einkEnabledSubtitle' => '去除動畫，並讓螢幕定期全螢幕重新整理',
			'settings.einkSectionAnimation' => '動畫與過渡',
			'settings.einkNoRouteTransition' => '去除頁面切換動畫',
			'settings.einkNoRouteTransitionSubtitle' => '進入和退出頁面直接出圖，不做滑動淡入',
			'settings.einkNoScrollBounce' => '去除捲動回彈',
			'settings.einkNoScrollBounceSubtitle' => '長圖模式拖到邊界直接停住',
			'settings.einkSectionLoading' => '載入',
			'settings.einkSectionRefresh' => '重新整理',
			'settings.einkRefreshMode' => '全螢幕重新整理方式',
			'settings.einkRefreshNone' => '不重新整理',
			'settings.einkRefreshWhite' => '白畫面刷新',
			'settings.einkRefreshFull' => '黑白全畫面刷新',
			'settings.einkRefreshHint' => '全螢幕重新整理會閃一次白或黑白，用來清掉上一頁殘影。',
			'settings.einkRefreshNow' => '立即全螢幕重新整理',
			'settings.einkRefreshDone' => '已完成全螢幕重新整理',
			'settings.einkAutoRefreshTurns' => '每翻 N 頁自動全螢幕重新整理',
			'settings.einkAutoRefreshOff' => '不自動重新整理',
			'settings.einkShowRefreshButton' => '顯示重新整理按鈕',
			'settings.einkShowRefreshButtonSubtitle' => '閱讀頁角落常駐，隨時手動全螢幕重新整理',
			'settings.einkNoSpinner' => '載入時不顯示旋轉載入動畫',
			'settings.einkNoSpinnerSubtitle' => '旋轉載入動畫會讓電子墨水螢幕反覆局部刷新並留下殘影',
			'settings.autoRealSr' => '自動超解析度',
			'settings.resolutionThreshold' => '解析度門檻值',
			'settings.debug' => '除錯',
			'settings.logAddress' => '記錄轉送位址',
			'settings.logAddressSubtitle' => '設定後即時轉送記錄至指定位址',
			'settings.memoryDebug' => '記憶體除錯',
			'settings.memoryDebugSubtitle' => '開啟後在介面顯示記憶體使用量資訊',
			'settings.blockRustHttpRequests' => '攔截 Rust HTTP 請求',
			'settings.blockRustHttpRequestsSubtitle' => '開啟後 Rust 端所有 HTTP 請求都會直接失敗，不會傳送到網路',
			'settings.forceEnableImpeller' => '強制啟用 Impeller',
			'settings.forceEnableImpellerSubtitle' => 'Android 實驗性渲染後端',
			'settings.colorPreview' => '來看看顏色',
			'settings.colorPreviewSubtitle' => '開啟調色頁面，快速預覽主題色',
			'settings.qjsRuntimeDebug' => 'QJS Runtime 除錯',
			'settings.qjsRuntimeDebugSubtitle' => '手動輸入 Runtime ID，擷取除錯快照',
			'settings.qjsRuntimeSnapshot' => '除錯快照',
			'settings.qjsRuntimeIdLabel' => 'Runtime ID',
			'settings.qjsRuntimeIdHint' => '例如 0a0e5858-a467-4702-994a-79e608a4589d',
			'settings.qjsRuntimeCapture' => '擷取快照',
			'settings.qjsRuntimeCapturing' => '擷取中',
			'settings.qjsRuntimeCopyOutput' => '複製輸出',
			'settings.qjsRuntimeNoOutput' => '尚無輸出',
			'settings.qjsRuntimeFillId' => '請先輸入 Runtime ID',
			'settings.qjsRuntimeCapturedAt' => ({required Object dateTime}) => '已擷取 ${dateTime}',
			'settings.qjsRuntimeCaptureFailed' => ({required Object error}) => '擷取失敗： ${error}',
			'settings.qjsRuntimeNoCopyContent' => '目前沒有可複製的內容',
			'settings.qjsRuntimeCopied' => '已複製到剪貼簿',
			'settings.colorPreviewVariableFont' => 'Variable Font 測試',
			'settings.colorPreviewFontLoaded' => ({required Object path}) => '已載入： ${path}',
			'settings.colorPreviewNoFont' => '還沒載入字型，先試推薦範例或手動選擇一個 TTF/OTF 檔案。',
			'settings.colorPreviewLoadRecommended' => '載入推薦範例',
			'settings.colorPreviewSelectFont' => '選擇字型檔案',
			'settings.colorPreviewByWeight' => '按 fontWeight 渲染',
			'settings.colorPreviewByVariableAxis' => '按 variable axis 渲染',
			'settings.colorPreviewSystemDefault' => '系統預設字型對照',
			'settings.colorPreviewLoadingFont' => '正在載入字型...',
			'settings.colorPreviewLoadSuccess' => '載入成功，可以直接比較不同字重。',
			'settings.colorPreviewLoadFailed' => ({required Object error}) => '載入失敗： ${error}',
			'settings.colorRed' => '紅色',
			'settings.colorPink' => '粉紅色',
			'settings.colorPurple' => '紫色',
			'settings.colorDeepPurple' => '深紫色',
			'settings.colorIndigo' => '靛藍色',
			'settings.colorBlue' => '藍色',
			'settings.colorLightBlue' => '淺藍色',
			'settings.colorCyan' => '青色',
			'settings.colorTeal' => '藍綠色',
			'settings.colorGreen' => '綠色',
			'settings.colorLightGreen' => '淺綠色',
			'settings.colorLime' => '萊姆綠',
			'settings.colorYellow' => '黃色',
			'settings.colorAmber' => '琥珀色',
			'settings.colorOrange' => '橘色',
			'settings.colorDeepOrange' => '深橘色',
			'settings.colorBrown' => '棕色',
			'settings.colorGrey' => '灰色',
			'settings.colorBlueGrey' => '藍灰色',
			'settings.coremlDebug' => 'CoreML 超解析度除錯',
			'settings.coremlDebugSubtitle' => '使用絕對路徑模型測試 CoreML 超解析度',
			'settings.aboutAndMore' => '關於與更多',
			'settings.changelog' => '更新紀錄',
			'settings.changelogSubtitle' => '檢視各個版本的更新紀錄',
			'settings.aboutApp' => '關於 App',
			'settings.aboutAppSubtitle' => '關於 Breeze 的詳細資訊',
			'settings.pluginManagement' => '插件管理',
			'settings.debugMode' => '除錯模式',
			'settings.debugAddress' => '除錯位址',
			'settings.notSet' => '未設定',
			'settings.clientMode' => '執行模式',
			'settings.clientModeTitle' => '執行模式與伺服器連線',
			'settings.clientModeSubtitle' => '純本機使用本機資料，或連接 breeze-server 使用完整 C/S 功能',
			'settings.clientModeLocal' => '純本機模式',
			'settings.clientModeServer' => '完整 C/S 模式',
			'settings.clientModeLocalDesc' => '資料與插件都在本機執行，無需伺服器',
			'settings.clientModeServerDesc' => '資料與插件執行在 breeze-server，便於多裝置共享',
			'settings.clientModeCurrent' => ({required Object mode}) => '目前：${mode}',
			'settings.clientModeWebForced' => '瀏覽器版固定使用伺服器端模式，無法切換到純本機',
			'settings.clientModeRestartTitle' => '需要重新啟動',
			'settings.clientModeRestartBody' => '執行模式已儲存，重新啟動 App後生效。',
			'settings.clientModeRestartNow' => '立即重新啟動',
			'settings.clientModeRestartLater' => '稍後',
			'settings.clientModeSwitched' => '執行模式已儲存，重新啟動 App後生效',
			'settings.clientNetwork' => '用戶端本機網路（本機 / 連伺服器端用）',
			'settings.clientNetworkSubtitle' => '本機代理、DoH 與內網策略；連線遠端伺服器端時同樣生效',
			'settings.serverNetwork' => '伺服器端網路（插件與下載對外連線）',
			'settings.serverNetworkSubtitle' => '作用於 breeze-server 的插件請求、圖片代理與下載',
			'settings.serverNetworkProxy' => '伺服器端 HTTP 代理',
			'settings.serverNetworkProxyHint' => 'http://127.0.0.1:7890',
			'settings.serverNetworkSocks5' => '伺服器端 SOCKS5 代理',
			'settings.serverNetworkSocks5Hint' => '127.0.0.1:1080',
			'settings.serverNetworkTlsVerify' => '驗證伺服器端 TLS 憑證',
			'settings.serverNetworkTlsVerifySubtitle' => '關閉後接受自簽憑證（與用戶端預設一致）',
			'settings.serverNetworkAllowPrivate' => '允許伺服器端存取內部網路',
			'settings.serverNetworkAllowPrivateSubtitle' => '關閉後伺服器端攔截內網 / 保留位址範圍',
			'settings.serverNetworkBlockedRequests' => '封鎖伺服器端插件請求',
			'settings.serverNetworkBlockedRequestsSubtitle' => '僅用於離線除錯',
			'settings.serverNetworkLoadFailed' => ({required Object error}) => '讀取伺服器端網路設定失敗：${error}',
			'settings.serverNetworkUnavailable' => '尚未連接伺服器端，無法讀取伺服器端網路設定',
			'settings.serverNetworkWebHint' => '瀏覽器由自身管理網路；這裡設定的是伺服器端（插件與下載對外連線）的網路。',
			'settings.serverSwitchToLocal' => '切換回純本機模式',
			'settings.serverSwitchToLocalSubtitle' => '伺服器端連不上時仍可繼續使用本機資料',
			'settings.serverNetworkSaved' => '伺服器端網路設定已儲存',
			'settings.serverStorage' => '伺服器端儲存',
			'settings.serverStorageSubtitle' => 'breeze-server 的下載內容、快取與資料庫佔用',
			'settings.serverStorageCache' => '伺服器端快取',
			'settings.serverStorageDownloads' => '伺服器端下載內容',
			'settings.serverStorageDatabase' => '伺服器端資料庫',
			'settings.serverStorageTotal' => '伺服器端總使用量',
			'settings.serverStorageLoadFailed' => ({required Object error}) => '讀取伺服器端儲存失敗：${error}',
			'settings.serverStorageUnavailable' => '尚未連接伺服器端，無法讀取伺服器端儲存',
			'settings.serverStorageRefresh' => '重新整理伺服器端儲存',
			'settings.serverStorageClear' => '清除伺服器端快取',
			'settings.serverStorageClearSubtitle' => '只刪除伺服器端的快取與暫存檔案，下載內容與資料庫不受影響',
			'settings.serverStorageCleared' => ({required Object size}) => '已清除伺服器端快取：${size}',
			'settings.serverStorageClearFailed' => ({required Object error}) => '清除伺服器端快取失敗：${error}',
			'settings.syncServerModeNotice' => '完整 C/S 模式下資料只存在伺服器端，雲端同步交由伺服器端處理；用戶端這邊的 WebDAV / S3 在此模式下不啟用。',
			'settings.syncServerCardTitle' => '伺服器端雲端同步',
			'settings.syncServerCardSubtitle' => '同步由 breeze-server 執行，對外請求走伺服器端的代理 / DoH / TLS 設定。',
			'settings.syncServerStatus' => '狀態',
			'settings.syncServerStatusNever' => '從未同步',
			'settings.syncServerStatusRunning' => '同步中',
			'settings.syncServerStatusSucceeded' => '上次同步成功',
			'settings.syncServerStatusFailed' => '上次同步失敗',
			'settings.syncServerDeviceId' => '伺服器端同步裝置 ID',
			'settings.syncServerAutoSyncOn' => '伺服器端按目前間隔在背景自動同步',
			'settings.syncServerAutoSyncOff' => '伺服器端背景自動同步未啟用',
			'settings.syncServerNotConfigured' => '伺服器端還沒有可用的同步服務，請先填寫 WebDAV / S3 並儲存。',
			'settings.syncServerBusy' => '伺服器端已有同步正在執行，請稍後再試',
			'settings.syncServerLastSyncedAt' => ({required Object time}) => '最近成功：${time}',
			'settings.syncServerLastError' => ({required Object error}) => '最近錯誤：${error}',
			'settings.syncServerSettingsSection' => '伺服器端同步設定',
			'settings.syncNow' => '立即同步',
			'settings.syncTestConnection' => '測試連線',
			'settings.syncTestSuccess' => '連線成功',
			'settings.syncForceUpload' => '強制覆蓋上傳',
			'settings.syncForceUploadSubtitle' => '略過解密預先檢查，直接用本機資料覆蓋雲端',
			'settings.syncForceUploadSuccess' => '已強制覆蓋雲端資料',
			'settings.syncServerSyncSuccess' => '伺服器端同步完成',
			'settings.downloadBehavior' => '下載行為',
			'bookshelf.title' => '書架',
			'bookshelf.favorite' => '收藏',
			'bookshelf.history' => '紀錄',
			'bookshelf.download' => '下載',
			'bookshelf.filter' => '篩選',
			'bookshelf.display' => '顯示',
			'bookshelf.hideFolders' => '不顯示資料夾',
			'bookshelf.hideFolderComics' => '隱藏資料夾及內部漫畫',
			'bookshelf.searchFolder' => '搜尋資料夾',
			'bookshelf.noMatchingFolder' => '沒有符合的資料夾',
			'bookshelf.gridColumns' => '格狀欄數',
			'bookshelf.gridColumnsAuto' => '自動',
			'bookshelf.gridColumnsCount' => ({required Object count}) => '${count} 列',
			'bookshelf.searchList' => '搜尋清單',
			'bookshelf.newFolder' => '新增資料夾',
			'bookshelf.reorderFolders' => '資料夾排序',
			'bookshelf.resetFolderOrder' => '還原預設',
			'bookshelf.reorderFoldersHint' => '拖動右側手柄或長按行調整目前目錄的資料夾順序',
			'bookshelf.pinFolderToTop' => '置頂',
			'bookshelf.changeFolderCover' => '更換封面',
			'bookshelf.folderCoverAuto' => '自動（使用最新加入的漫畫）',
			'bookshelf.folderCoverEmpty' => '該資料夾裡還沒有漫畫',
			'bookshelf.manage' => '管理',
			'bookshelf.importComic' => '匯入漫畫',
			'bookshelf.importExternalComic' => '匯入外部漫畫',
			'bookshelf.importExternalStarted' => '開始匯入外部漫畫',
			'bookshelf.importExternalFolder' => '選擇資料夾',
			'bookshelf.importExternalFolderHint' => '掃描資料夾中的圖片與壓縮檔',
			'bookshelf.importExternalArchive' => '選擇壓縮檔',
			_ => null,
		} ?? switch (path) {
			'bookshelf.importExternalArchiveHint' => '支援 CBZ / CBR / CB7 / CBT',
			'bookshelf.importExternalCompleted' => ({required Object title, required Object chapters, required Object images}) => '匯入完成：${title}（${chapters} 章 / ${images} 張圖）',
			'bookshelf.importUncategorized' => '未分類',
			'bookshelf.folderHint' => '書架說明',
			'bookshelf.removeFromFolder' => '移出資料夾',
			'bookshelf.deleteFavorite' => '刪除收藏',
			'bookshelf.deleteHistory' => '刪除瀏覽紀錄',
			'bookshelf.deleteDownload' => '刪除下載紀錄',
			'bookshelf.confirmDeleteSelected' => ({required Object count}) => '確定要刪除選取的 ${count} 筆紀錄嗎？',
			'bookshelf.deletedRecords' => ({required Object count}) => '已刪除 ${count} 筆紀錄',
			'bookshelf.noFilterSource' => '尚無可篩選的插件來源',
			'bookshelf.sort' => '排序',
			'bookshelf.sortDesc' => '時間(晚→早)',
			'bookshelf.sortAsc' => '時間(早→晚)',
			'bookshelf.viewSortDesc' => '觀看時間(晚→早)',
			'bookshelf.viewSortAsc' => '觀看時間(早→晚)',
			'bookshelf.source' => '漫畫來源',
			'bookshelf.deselectAll' => '取消全選',
			'bookshelf.renameFolder' => '重新命名收藏資料夾',
			'bookshelf.createFolder' => '新增收藏資料夾',
			'bookshelf.folderActions' => '資料夾',
			'bookshelf.dissolveFolders' => '解散資料夾',
			'bookshelf.dissolveDescription' => '確認解散資料夾？',
			'bookshelf.pendingItems' => '待新增專案',
			'bookshelf.addItems' => '新增專案',
			'bookshelf.multiSelect' => '多選',
			'bookshelf.copyTo' => '複製到',
			'bookshelf.batchExport' => '批次匯出',
			'bookshelf.batchDeleteFailed' => '批次刪除失敗',
			'bookshelf.deleteSelected' => '刪除已選取項目',
			'bookshelf.cancel' => '取消選擇',
			'bookshelf.selectedCount' => ({required Object count}) => '已選擇 ${count} 項',
			'bookshelf.folderComicCount' => ({required Object count}) => '${count} 本',
			'bookshelf.selectTargetFolder' => '選擇目標資料夾（可多選）',
			'bookshelf.confirmDeleteFolderTitle' => '確認刪除',
			'bookshelf.confirmDeleteFolderContent' => '確定要刪除該資料夾嗎？資料夾內的內容會被連同內容一併刪除。',
			'bookshelf.confirmRemoveComicTitle' => '從資料夾移除',
			'bookshelf.confirmRemoveComicContent' => ({required Object title}) => '確定要從目前資料夾移除《${title}》嗎？',
			'bookshelf.importComicZipOnly' => '開始匯入漫畫（僅支援 zip）',
			'bookshelf.importStarted' => '開始匯入漫畫（僅支援 zip）',
			'bookshelf.importCompleted' => ({required Object title}) => '匯入完成：${title}',
			'bookshelf.comicExists' => '漫畫已存在',
			'bookshelf.confirmOverwriteImport' => ({required Object title}) => '《${title}》已經存在於下載清單中，是否覆蓋匯入？',
			'bookshelf.noExportableComics' => '選取的專案中沒有可匯出的漫畫',
			'bookshelf.batchExportCompleted' => ({required Object success, required Object total}) => '批次匯出完成：${success}/${total}',
			'bookshelf.batchExportFailed' => ({required Object error}) => '批次匯出失敗： ${error}',
			'bookshelf.confirmDeleteSelectedTitle' => '確認刪除',
			'bookshelf.confirmDeleteSelectedContent' => '確定要刪除選取的資料夾和漫畫嗎？資料夾會連同內容一併刪除。',
			'bookshelf.cancelSelect' => '取消選擇',
			'bookshelf.selectAll' => '全選',
			'bookshelf.moveTo' => '移動到',
			'bookshelf.addToFolder' => '加入資料夾',
			'bookshelf.folderName' => '資料夾名稱',
			'bookshelf.createSubfolder' => '在此資料夾下新增子資料夾',
			'bookshelf.helpContent' => '• 收藏和書架是連動的：收藏一本漫畫，它會出現在書架裡；只有把這本漫畫從所有收藏資料夾裡都刪除，才會自動取消收藏。\n• 在漫畫詳細資訊頁「取消收藏」，會一次從所有收藏資料夾裡移除這本漫畫。\n• 下載也是一樣：只有把一本漫畫從所有下載資料夾裡都刪除，才會自動刪除它的下載檔案。',
			'bookshelf.folderCreated' => '資料夾建立成功',
			'bookshelf.noComic' => '還沒有漫畫',
			'bookshelf.noHistory' => '還沒有閱讀紀錄',
			'bookshelf.noDownload' => '還沒有下載紀錄',
			'bookshelf.nothingHere' => '什麼都沒有',
			'bookshelf.deleteAllDownloadRecordsAndFiles' => '刪除所有下載紀錄及其檔案',
			'bookshelf.clearHistoryRecords' => '清除瀏覽紀錄',
			'bookshelf.confirmDeleteAllDownloadsContent' => '確定要刪除所有下載紀錄及其檔案嗎？此操作無法復原！',
			'bookshelf.confirmClearHistoryContent' => '確定要清除瀏覽紀錄嗎？此操作無法復原！',
			'bookshelf.allDownloadRecordsAndFilesDeleted' => '所有下載紀錄及其檔案已刪除',
			'bookshelf.historyRecordsCleared' => '瀏覽紀錄已清除',
			'bookshelf.batchExportTitle' => '選擇匯出方式',
			'bookshelf.batchExportSubtitle' => '請選擇批次匯出為壓縮檔或資料夾',
			'bookshelf.importCancelled' => '已取消匯入',
			'bookshelf.importEpisodeFallback' => ({required Object index}) => '第${index}集',
			'bookshelf.importMissingJson' => '匯入目錄缺少必要的 JSON 檔案',
			'bookshelf.importVersionUnsupported' => '該版本無法匯入，請使用較新的軟體版本匯出後匯入',
			'bookshelf.importMissingSource' => '該匯出檔案缺少來源資訊，請使用新版軟體重新匯出後再匯入',
			'bookshelf.importMissingComicId' => '無法取得漫畫 ID',
			'bookshelf.importNoComicDir' => '未在壓縮檔中找到可匯入的漫畫目錄',
			'bookshelf.importMultipleComicDirs' => '壓縮檔中包含多個漫畫目錄，請每次只匯入一本',
			'bookshelf.importComicExistsUncovered' => ({required Object title}) => '漫畫《${title}》已存在，未覆蓋匯入',
			'bookshelf.folderNameEmpty' => '資料夾名稱不可空白',
			'bookshelf.folderNameSlash' => '資料夾名稱不可包含 /',
			'bookshelf.folderNameExists' => '目前路徑下已存在同名資料夾',
			'bookshelf.targetFolderNameExists' => ({required Object name}) => '目標位置已存在同名資料夾：${name}',
			'bookshelf.cannotMoveFolderToSelf' => '無法將資料夾移動至本身',
			'bookshelf.cannotMoveParentToChild' => '無法將父資料夾移動到子資料夾中',
			'bookshelf.cannotCopyFolderToSelfOrChild' => '不能複製資料夾至本身或其子資料夾下',
			'bookshelf.moveFoldersOnlyOneTarget' => '移動資料夾時只能選擇一個目標資料夾',
			'bookshelf.confirmDeleteSelectedFavorites' => ({required Object count}) => '確定要刪除選取的 ${count} 筆收藏紀錄嗎？',
			'bookshelf.confirmDeleteSelectedHistory' => ({required Object count}) => '確定要刪除選取的 ${count} 筆瀏覽紀錄嗎？',
			'bookshelf.confirmDeleteSelectedDownloads' => ({required Object count}) => '確定要刪除選取的 ${count} 筆下載紀錄及檔案嗎？',
			'comicEdit.title' => '編輯漫畫',
			'comicEdit.lockedTitle' => '暫時不能編輯',
			'comicEdit.lockedMessage' => '該漫畫還有未完成的下載任務，請先在下載任務頁完成或取消。',
			'comicEdit.basicInfo' => '基本資訊',
			'comicEdit.chapters' => '章節',
			'comicEdit.images' => '圖片',
			'comicEdit.comicTitle' => '漫畫標題',
			'comicEdit.titleHint' => '輸入新的漫畫標題',
			'comicEdit.changeCover' => '更換封面',
			'comicEdit.chooseFromComic' => '從漫畫圖片選擇',
			'comicEdit.chooseCoverImage' => '選擇封面圖片',
			'comicEdit.saveTitle' => '儲存標題',
			'comicEdit.titleEmpty' => '標題不可空白',
			'comicEdit.chapterName' => '章節名稱',
			'comicEdit.chapterNameHint' => '輸入章節名稱',
			'comicEdit.chapterNameEmpty' => '章節名稱不可空白',
			'comicEdit.addChapter' => '新增章節',
			'comicEdit.addChapterHint' => '輸入新章節名稱',
			'comicEdit.renameChapter' => '重新命名章節',
			'comicEdit.deleteChapter' => '刪除章節',
			'comicEdit.deleteChapterConfirm' => ({required Object name}) => '確定刪除章節「${name}」及其未被使用的圖片嗎？',
			'comicEdit.pagesCount' => ({required Object count}) => '${count} 頁',
			'comicEdit.emptyChapter' => '本章尚無圖片',
			'comicEdit.selectChapter' => '選擇章節',
			'comicEdit.noChapters' => '還沒有章節',
			'comicEdit.moveToChapter' => '移動到章節',
			'comicEdit.selectedCount' => ({required Object count}) => '已選 ${count} 張',
			'comicEdit.movedCount' => ({required Object count}) => '已移動 ${count} 張圖片',
			'comicEdit.deleteImagesTitle' => '刪除圖片',
			'comicEdit.deleteImagesMessage' => ({required Object count}) => '確定刪除選取的 ${count} 張圖片嗎？',
			'comicEdit.deletedCount' => ({required Object count}) => '已刪除 ${count} 張圖片',
			'comicEdit.selectAll' => '全選',
			'comicEdit.clearSelection' => '取消選擇',
			'comicEdit.reorderHint' => '長按拖動排序',
			'comicEdit.saveSuccess' => '已儲存',
			'comicEdit.coverUpdated' => '封面已更新',
			'comicEdit.chapterAdded' => '章節已新增',
			'comicEdit.chapterRenamed' => '章節已重新命名',
			'comicEdit.chapterDeleted' => '章節已刪除',
			'comicEdit.importChapters' => '匯入章節',
			'comicEdit.importImages' => '匯入圖片',
			'comicEdit.chaptersImported' => '章節已匯入',
			'comicEdit.imagesImported' => ({required Object count}) => '已匯入 ${count} 張圖片',
			'comicEdit.editVolume' => '編輯分卷',
			'comicEdit.volumeHint' => '輸入分卷名稱，留空表示不分組',
			'comicEdit.volumeLabel' => ({required Object name}) => '分卷：${name}',
			'comicEdit.volumeUpdated' => '分卷已更新',
			'comicEdit.imageMissing' => '圖片檔案缺失',
			'comicEdit.busy' => '處理中...',
			'comicEdit.notFound' => '下載紀錄不存在',
			'comicEdit.loadFailed' => '載入失敗',
			'comicInfo.follow' => '加入追蹤更新',
			'comicInfo.unfollow' => '不再追蹤更新',
			'comicInfo.exportComic' => '匯出漫畫',
			'comicInfo.cloudCollect' => '雲端收藏',
			'comicInfo.cloudCollectDisabled' => '該插件尚不支援此功能',
			'comicInfo.collectingToCloud' => '正在收藏至雲端...',
			'comicInfo.removingCloudCollection' => '正在取消雲端收藏...',
			'comicInfo.cloudCollectSuccess' => '雲端收藏成功',
			'comicInfo.cloudUncollectSuccess' => '已取消雲端收藏',
			'comicInfo.cloudCollectIncomplete' => '雲端收藏操作未完成',
			'comicInfo.discontinued' => '此漫畫已下架',
			'comicInfo.likes' => ({required Object count}) => '按讚 ${count}',
			'comicInfo.comments' => ({required Object count}) => '留言 ${count}',
			'comicInfo.collect' => '收藏',
			'comicInfo.download' => '下載',
			'comicInfo.downloadForbidden' => '該插件尚不支援此功能',
			'comicInfo.addedToCollection' => '已新增收藏',
			'comicInfo.removedFromCollection' => '已取消收藏',
			'comicInfo.confirmUncollectTitle' => '確認取消收藏',
			'comicInfo.confirmUncollectContent' => '此操作會刪除該漫畫在所有資料夾的紀錄，確定要刪除嗎？',
			'comicInfo.commentForbidden' => '該插件尚不支援此功能',
			'comicInfo.commentForbiddenTitle' => '禁止留言',
			'comicInfo.chooseLocalFavoriteFolders' => '選擇本機收藏資料夾',
			'comicInfo.back' => '返回',
			'comicInfo.exportTitle' => '選擇匯出方式',
			'comicInfo.exportSubtitle' => '請選擇將漫畫匯出為壓縮檔還是資料夾：',
			'comicInfo.folder' => '資料夾',
			'comicInfo.zip' => '壓縮檔',
			'comicInfo.exportSuccess' => '匯出成功',
			'comicInfo.detailsNotLoaded' => '目前詳細資訊尚未載入完成',
			'comicInfo.followed' => '已加入追蹤更新',
			'comicInfo.unfollowed' => '已取消追蹤更新',
			'comicInfo.confirmUnfollowTitle' => '取消追蹤更新',
			'comicInfo.confirmUnfollowContent' => ({required Object title}) => '確定不再追蹤更新《${title}》嗎？',
			'comicInfo.noChapters' => '尚無章節資訊',
			'comicInfo.chapterList' => '章節目錄',
			'comicInfo.preview' => '預覽',
			'comicInfo.episodeCount' => ({required Object count}) => '${count} 話',
			'comicInfo.episodeFallback' => ({required Object index}) => '${index}',
			'comicInfo.episodeLabel' => ({required Object index}) => '${index}',
			'comicInfo.groupEpisodeCount' => ({required Object count}) => '${count} 話',
			'comicInfo.untitledGroup' => '未分組',
			'comicInfo.downloadGroup' => '下載此分組',
			'comicInfo.author' => '作者',
			'comicInfo.tags' => '標籤',
			'comicInfo.works' => '作品',
			'comicInfo.views' => ({required Object count}) => '瀏覽次數：${count}',
			'comicInfo.updateTime' => ({required Object time}) => '更新時間：${time}',
			'comicInfo.startRead' => '開始閱讀',
			'comicInfo.continueRead' => '繼續閱讀',
			'comicInfo.lastRead' => '上次讀到',
			'comicInfo.chapters' => '章節',
			'comicInfo.related' => '相關推薦',
			'comicInfo.description' => '簡介',
			'comicInfo.collapse' => '收合',
			'comicInfo.expandFullText' => '展開全文',
			'comicInfo.readHistory' => '閱讀紀錄',
			'comicInfo.copied' => ({required Object label}) => '已複製：${label}',
			'comicInfo.copiedToClipboard' => ({required Object name}) => '已將 ${name} 複製到剪貼簿',
			'comicInfo.liking' => '按讚中...',
			'comicInfo.unliking' => '取消按讚中...',
			'comicInfo.likeSuccess' => '按讚成功',
			'comicInfo.unlikeSuccess' => '已取消按讚',
			'comicInfo.likeDisabled' => '該插件尚不支援此功能',
			'comicInfo.localCollectFailed' => ({required Object error}) => '本機收藏失敗： ${error}',
			'comicInfo.likeFailed' => ({required Object error}) => '按讚失敗： ${error}',
			'comicInfo.loadFailedWithError' => ({required Object error}) => '${error}\n載入失敗，請重試。',
			'comicInfo.exportPermissionDenied' => '未授予所有檔案存取權限，匯出已取消',
			'comicInfo.exportFailedWithError' => ({required Object error}) => '匯出失敗，請重試。\n${error}',
			'comicInfo.exportDirectory' => ({required Object displayPath}) => '匯出目錄：${displayPath}',
			'comicInfo.exportPathTooLong' => '匯出目錄路徑過長，無法建立有效的匯出結構',
			'comicInfo.zipExportPathTooLong' => '指定的 zip 匯出路徑超出系統路徑長度限制',
			'comicInfo.downloadPathTooLong' => '下載目錄路徑過長，無法建立有效的 zip 檔案路徑',
			'comicInfo.uniqueFileNameTooLong' => '無法為章節建立不重複的檔名：超出路徑長度限制',
			'comicInfo.exportFolderComplete' => ({required Object title}) => '漫畫${title}匯出為資料夾完成',
			'comicInfo.exportZipComplete' => ({required Object title}) => '漫畫${title}匯出為 zip 完成',
			'comicInfo.exportComicNotFound' => ({required Object comicId}) => '找不到可匯出的下載漫畫： ${comicId}',
			'comicInfo.exportZipWriteFailed' => '伺服器端匯出返回空資料，寫檔案失敗',
			'comicInfo.pluginInvalidFavorited' => '插件未回傳有效 favorited 狀態',
			'comicInfo.pluginInvalidLiked' => '插件未回傳有效 liked 狀態',
			'comicInfo.addToCustomFolder' => '新增到自訂收藏資料夾',
			'comicInfo.addedToFolder' => ({required Object name}) => '已新增到收藏資料夾： ${name}',
			'comicInfo.skipAdd' => '略過/不新增',
			'comicInfo.confirmAdd' => '確定新增',
			'comicInfo.resolveComicIdFailed' => ({required Object type}) => '無法解析閱讀 comicId：${type}',
			'comicInfo.resolveEpsCountFailed' => ({required Object type}) => '無法解析閱讀章節數： ${type}',
			'reader.pageMode' => '翻頁模式',
			'reader.fullscreen' => '全螢幕模式',
			'reader.leftHandMode' => '左手模式',
			'reader.rightHandMode' => '右手模式',
			'reader.reverseHorizontalPageTurn' => '反轉左右方向鍵',
			'reader.reverseHorizontalPageTurnSubtitle' => '交換左右方向鍵的翻頁方向，適合從右到左的日漫',
			'reader.webtoonTapPageTurn' => '條漫點選翻動',
			'reader.enableWebtoonTapPageTurn' => '允許點選上下翻動',
			'reader.webtoonTapPageTurnSubtitle' => '條漫模式下點選上方/下方區域翻動，中央區域仍用於開啟操作列',
			'reader.readingMode' => '閱讀模式',
			'reader.perComicReadMode' => '啟用本漫畫設定',
			'reader.perComicReadModeSubtitle' => '僅目前漫畫生效',
			'reader.perComicFollowGlobal' => '跟隨全域設定',
			'reader.perComicGlobalIs' => '全域設定為',
			'reader.perComicThisComic' => '本漫畫',
			'reader.infoDisplay' => '資訊項目顯示',
			'reader.pageNumber' => '頁碼',
			'reader.pageNumberSubtitle' => '顯示目前頁/總頁數',
			'reader.networkStatus' => '網路狀態',
			'reader.networkStatusSubtitle' => 'Linux 下可能不準確',
			'reader.battery' => '電量',
			'reader.time' => '時間',
			'reader.verticalPositionTop' => '頂部',
			'reader.verticalPositionBottom' => '底部',
			'reader.horizontalPositionLeft' => '左側',
			'reader.horizontalPositionCenter' => '置中',
			'reader.horizontalPositionRight' => '右側',
			'reader.readingDirectionLtr' => '從左到右',
			'reader.readingDirectionRtl' => '從右到左',
			'reader.readingDirectionVertical' => '從上到下',
			'reader.webtoon' => '條漫',
			'reader.singlePageLtr' => '單頁式（從左到右）',
			'reader.singlePageRtl' => '單頁式（從右到左）',
			'reader.doublePage' => '雙頁閱讀',
			'reader.doublePageSubtitle' => '在目前閱讀模式中啟用雙頁並排',
			'reader.doublePageSeamless' => '雙頁無縫',
			'reader.doublePageSeamlessSubtitle' => '左右各佔一半寬度，按圖片比例獨立顯示並消除中間留白',
			'reader.doublePageLeadingBlank' => '首頁留白',
			'reader.doublePageLeadingBlankSubtitle' => '在每章最前插入一頁空白，使配對整體錯一位',
			'reader.landscapeReader' => '橫向閱讀',
			'reader.landscapeReaderSubtitle' => '閱讀時切換為橫向，離開後還原原來的方向',
			'reader.autoDoublePage' => '橫向自動雙頁',
			'reader.autoDoublePageSubtitle' => '橫向時自動切換為雙頁，直向時自動切換回單頁',
			'reader.showStatusBar' => '顯示狀態列',
			'reader.showStatusBarSubtitle' => '閱讀時保留頂部狀態列，僅隱藏底部導覽列',
			'reader.themeMode' => '系統模式',
			'reader.autoRead' => '自動閱讀',
			'reader.autoReadSubtitle' => '開啟後自動捲動',
			'reader.autoReadHidePauseButton' => '隱藏暫停按鈕',
			'reader.autoReadHidePauseButtonSubtitle' => '自動閱讀繼續執行，但不顯示閱讀頁上的暫停/播放按鈕',
			'reader.autoReadSmooth' => '平滑捲動',
			'reader.autoReadSmoothSubtitle' => '條漫模式下連續勻速捲動，關閉則按間隔分段前往',
			'reader.webtoonScrollDistance' => '條漫捲動距離',
			'reader.webtoonScrollInterval' => '條漫捲動間隔',
			'reader.singlePageScrollInterval' => '單頁式捲動間隔',
			'reader.preload' => '預載入',
			'reader.preloadImageCount' => '預載入圖片數量',
			'reader.preloadImageCountSubtitle' => '提前下載目前閱讀位置之後的圖片',
			'reader.preloadChapterCount' => '預載入章節數量',
			'reader.preloadChapterCountSubtitle' => '提前載入後續章節資訊',
			'reader.imageDecodeMode' => '圖片解碼模式',
			'reader.imageDecodeSmart' => '智慧高畫質',
			'reader.imageDecodeSmartSubtitle' => '平時按螢幕像素解碼省記憶體；放大後自動對目前頁面切換為原圖解析度',
			'reader.imageDecodeScreen' => '螢幕像素',
			'reader.imageDecodeScreenSubtitle' => '一律按螢幕物理像素寬度解碼，最省記憶體，但低解析度螢幕放大後會變模糊',
			'reader.imageDecodeOriginal' => '原圖解析度',
			'reader.imageDecodeOriginalSubtitle' => '一律按原圖完整解析度解碼，清晰度最高但會佔用更多記憶體',
			'reader.background' => '閱讀背景',
			'reader.auto' => '自動',
			'reader.black' => '黑色',
			'reader.white' => '白色',
			'reader.grey' => '灰色',
			'reader.readingExperience' => '閱讀體驗',
			'reader.disableAnimation' => '關閉翻頁動畫',
			'reader.disableAnimationSubtitle' => '關閉整頁翻頁動畫，小幅捲動動畫不受影響',
			'reader.readFilter' => '閱讀濾鏡（僅深色模式）',
			'reader.readFilterSubtitle' => '僅在閱讀介面生效，可降低夜間閱讀亮度',
			'reader.filterIntensity' => '濾鏡強度',
			'reader.einkOptimization' => '電子墨水螢幕最佳化（僅橫向）',
			'reader.einkOptimizationSubtitle' => '翻頁後先白畫面再顯示圖片',
			'reader.einkDelay' => '白畫面時長',
			'reader.sidePadding' => '兩側留白',
			'reader.sidePaddingSubtitle' => '自訂左右留白比例',
			'reader.sidePaddingPercent' => '每側留白比例',
			'reader.batterySubtitle' => '預設關閉，可按需開啟',
			'reader.timeSubtitle' => '顯示目前時間',
			'reader.infoBarPosition' => '資訊列位置',
			'reader.showInStatusBar' => '顯示在狀態列',
			'reader.showInStatusBarSubtitle' => '開啟後，頂部資訊列會進入系統狀態列區域',
			'reader.edgePadding' => '邊緣間距',
			'reader.infoBarStyle' => '資訊列樣式',
			'reader.backgroundOpacity' => '背景不透明度',
			'reader.fontSize' => '字型大小',
			'reader.allHiddenNotice' => '目前已全部關閉，閱讀頁中的資訊列會完全隱藏。',
			'reader.edgePaddingDisabled' => '橫向在中間時，邊緣間距不會生效。',
			'reader.settings' => '閱讀',
			'reader.previousChapter' => '上一話',
			'reader.nextChapter' => '下一話',
			'reader.backToHome' => '返回首頁',
			'reader.jumpToChapterTitle' => '前往章節',
			'reader.jumpToChapterMessage' => ({required Object chapter}) => '要前往 ${chapter} 嗎？',
			'reader.selectChapter' => '選擇章節',
			'reader.chapterOrderAsc' => '正序',
			'reader.chapterOrderDesc' => '倒序',
			'reader.locateCurrentChapter' => '定位至目前章節',
			'reader.enterFullscreen' => '全螢幕（f11）',
			'reader.exitFullscreen' => '結束全螢幕',
			'reader.chapterTransition' => '章節銜接中',
			'reader.showChapterTransitionCard' => '章節銜接卡片',
			'reader.showChapterTransitionCardSubtitle' => '在章節之間顯示銜接卡片，關閉後直接銜接下一話內容',
			'reader.transitionSwipeToLoad' => '繼續翻頁載入',
			'reader.transitionLoaded' => '載入完成',
			'reader.transitionLoadFailedRetry' => '載入失敗，點選重試',
			'reader.pullDownToPrevChapter' => '繼續下拉前往上一話',
			'reader.releaseToJumpPrevChapter' => '放開前往上一話',
			'reader.releaseToLoadPrevChapter' => '放開載入上一話',
			'reader.pullUpToNextChapter' => '繼續上拉前往下一話',
			'reader.releaseToJumpNextChapter' => '放開前往下一話',
			'reader.releaseToLoadNextChapter' => '放開載入下一話',
			'reader.chapterNotDownloaded' => '章節未下載',
			'reader.loadFailedWithResult' => ({required Object result}) => '${result}\n載入失敗',
			'reader.chapterOrder' => ({required Object order}) => '章節 ${order}',
			'reader.doubleTapAction' => '連按兩下操作',
			'reader.doubleTapZoom' => '連按兩下縮放',
			'reader.doubleTapZoomSubtitle' => '連按兩下圖片可在縮放和還原之間切換',
			'reader.doubleTapOpenMenu' => '連按兩下開啟操作列',
			'reader.doubleTapOpenMenuSubtitle' => '連按兩下頁面開啟操作列（與連按兩下縮放互斥）',
			'reader.volumeKeyPageTurn' => '音量鍵翻頁',
			'reader.enableVolumeKeyPageTurn' => '啟用音量鍵翻頁',
			'reader.volumeKeyPageTurnSubtitle' => '開啟後可用音量鍵上下翻頁/滑動',
			'reader.experimentalFeatures' => '實驗性功能',
			'reader.zoomedContinuousScroll' => '條漫放大後連續捲動',
			'reader.zoomedContinuousScrollSubtitle' => '僅條漫模式。放大後單指上下拖動可繼續捲動；手勢異常時請關閉',
			'reader.webtoonScrollSection' => '條漫滑動',
			'reader.webtoonScrollLimit' => '限制條漫滑動速度',
			'reader.webtoonScrollLimitSubtitle' => '降低單次滑動後的慣性滑動距離並關閉連續滑動加速',
			'reader.webtoonScrollSpeed' => '滑動慣性強度',
			'reader.screenHeightPercent' => '% 螢幕高度',
			'reader.milliseconds' => 'ms',
			'reader.percent' => '%',
			'reader.pixels' => 'px',
			'reader.gesture' => '手勢',
			'reader.infoBar' => '資訊列',
			'reader.pauseAutoRead' => '暫停自動閱讀',
			'reader.resumeAutoRead' => '繼續自動閱讀',
			'reader.imageLoadFailedRetry' => ({required Object error}) => '${error}\n載入失敗，點選重試',
			'reader.imageSavedTo' => ({required Object path}) => '圖片已儲存至： ${path}',
			'reader.imageSavedToAlbum' => '圖片已儲存到相簿！',
			'reader.imageSaveFailed' => '圖片儲存失敗！',
			'reader.saveImagePermissionDenied' => '儲存失敗： 請在系統設定中授予相簿存取權限',
			'reader.imageSaveFailedWithError' => ({required Object error}) => '儲存失敗： ${error}',
			'plugin.store' => '插件商店',
			'plugin.searchHint' => '搜尋插件名稱或作者...',
			'plugin.localInstall' => '本機安裝',
			'plugin.networkInstall' => '網路安裝',
			'plugin.cloudPlugins' => '雲端插件',
			'plugin.loginSuccess' => '請在網頁中完成登入，Breeze 會自動同步 Cookie',
			'plugin.chromiumFallbackUnsupported' => '目前平台不支援外部 Chromium 自動登入備援',
			'plugin.switchingToExternalBrowser' => '內建 WebView 登入受限，正在切換外部瀏覽器...',
			'plugin.chromiumNotFound' => '未偵測到 Chromium 瀏覽器，請先安裝 Chrome',
			'plugin.browserSwitched' => ({required Object browser}) => '已切換到 ${browser}，登入完成後會自動同步 Cookie',
			'plugin.invalidLink' => ({required Object url}) => '無效連結： ${url}',
			'plugin.cannotOpenLink' => ({required Object url}) => '無法開啟連結： ${url}',
			'plugin.readLocalPluginFailed' => ({required Object error}) => '讀取本機插件失敗： ${error}',
			'plugin.unsupportedLocalFileType' => ({required Object fileName}) => '不支援的本機檔案型別，僅支援 .js / .cjs / .br 檔案：${fileName}',
			'plugin.addFromNetwork' => '從網路新增插件',
			'plugin.urlCannotBeEmpty' => 'URL 不可空白',
			'plugin.startInstall' => '開始安裝',
			'plugin.pluginSettingsTitle' => ({required Object name}) => '${name} 設定',
			'plugin.debugConfigUpdated' => '插件除錯設定已更新',
			'plugin.debugUrlServerHint' => '完整 C/S 模式下由伺服器端擷取該位址',
			'plugin.deletePlugin' => '刪除插件',
			'plugin.confirmDeletePlugin' => '確認刪除該插件？此操作將刪除插件及其相關資料。',
			'plugin.deleteFailed' => ({required Object error}) => '刪除失敗： ${error}',
			'plugin.pluginDeleted' => '插件已刪除',
			'plugin.executeFailed' => ({required Object error}) => '執行失敗： ${error}',
			'plugin.deletePluginSubtitle' => '完全刪除插件，並刪除相關資料',
			'plugin.debugMode' => '除錯模式',
			'plugin.debugAddress' => '除錯位址',
			'plugin.accountLogin' => '帳號登入',
			'plugin.accountLoginSubtitle' => '前往登入',
			'plugin.pluginDetail' => '插件詳細資訊',
			'plugin.pluginDetailSubtitle' => '檢視插件介紹與首頁',
			'plugin.pluginSettings' => '插件設定',
			'plugin.noUserInfo' => '尚無使用者資訊',
			'plugin.operations' => '操作',
			'plugin.management' => '插件管理',
			'plugin.installed' => '已安裝',
			'plugin.notInstalled' => '未安裝',
			'plugin.update' => '更新',
			'plugin.install' => '安裝',
			'plugin.uninstall' => '解除安裝',
			'plugin.author' => '作者',
			'plugin.version' => '版本',
			'plugin.description' => '說明',
			'plugin.repo' => '倉庫',
			'plugin.homepage' => '首頁',
			'plugin.githubRepo' => 'GitHub 倉庫',
			'plugin.download' => '下載',
			'plugin.downloadUpdate' => '下載更新',
			'plugin.overwriteInstall' => '覆蓋安裝',
			'plugin.updateAvailable' => '可更新',
			'plugin.installSuccess' => '安裝成功',
			'plugin.overwriteInstallSuccess' => '覆蓋安裝成功',
			'plugin.noCloudPlugins' => '尚無雲端插件',
			'plugin.noMatchingPlugins' => '沒有符合的插件',
			'plugin.networkInstallHint' => '請輸入插件指令碼 URL',
			'plugin.cloudPluginsLoadFailed' => ({required Object error}) => '雲端插件清單載入失敗： ${error}',
			'plugin.installingFromCloud' => ({required Object name}) => '正在下載並安裝 ${name}...',
			'plugin.updatingFromCloud' => ({required Object name}) => '正在更新 ${name}...',
			'plugin.overwritingFromCloud' => ({required Object name}) => '正在覆蓋安裝 ${name}...',
			'plugin.installingFromLocal' => '正在安裝本機插件...',
			'plugin.installingFromNetwork' => '正在下載網路插件...',
			'plugin.cloudDownloadFailed' => ({required Object error}) => '雲端下載失敗： ${error}',
			'plugin.networkDownloadFailed' => ({required Object error}) => '網路下載插件失敗： ${error}',
			'plugin.remoteAssetNotFound' => '遠端插件檔案不存在（404），可能已被刪除或版本已更新，請稍後重試或檢查更新位址',
			'plugin.githubRateLimited' => 'GitHub 存取受限（疑似 IP 被限速），請稍後重試或切換網路；若插件確實不存在也會顯示 404',
			'plugin.remoteReturnedWebPage' => '遠端回傳了網頁而非插件檔案，通常是遠端檔案不存在或連結已失效，請檢查插件倉庫的更新位址',
			'plugin.remoteEmptyResponse' => '遠端回傳內容為空，請稍後重試或檢查更新位址',
			'plugin.remoteAccessDenied' => ({required Object status}) => '遠端拒絕存取（HTTP ${status}），請檢查網路或稍後重試',
			'plugin.remoteServerError' => ({required Object status}) => '遠端伺服器異常（HTTP ${status}），請稍後重試',
			'plugin.remoteHttpError' => ({required Object status}) => '遠端請求失敗（HTTP ${status}），請稍後重試',
			'plugin.downloadedScriptInvalid' => '下載到的檔案不是有效的插件指令碼（疑似網頁或錯誤頁），請檢查遠端檔案是否存在後再試',
			'plugin.downloadedScriptCorrupted' => '下載到的插件檔案已損壞或解壓縮失敗，請稍後重試',
			'plugin.networkUnstableRetry' => '網路不穩定，下載失敗，請檢查網路後重試',
			'plugin.cloudVersion' => ({required Object version}) => '雲端 ${version}',
			'plugin.localVersion' => ({required Object version}) => '本機 ${version}',
			'plugin.loginTitle' => ({required Object name}) => '${name} 登入',
			'plugin.cookieSynced' => '登入 Cookie 已同步',
			'plugin.executeSuccess' => '執行成功',
			'plugin.userInfoTitle' => '使用者資訊',
			'plugin.userInfoLoadFailed' => '使用者資訊載入失敗',
			'plugin.unnamedAction' => '未命名操作',
			'plugin.pluginSettingsLoading' => '插件設定載入中...',
			'plugin.pluginSettingsLoadFailed' => '插件設定載入失敗',
			'plugin.actionNotExecutable' => '動作不可執行： 缺少 fnPath',
			'plugin.saved' => '已儲存',
			'plugin.close' => '關閉',
			'plugin.sync' => '同步',
			'plugin.syncSubtitle' => '透過 npm / updateUrl 檢查並更新插件',
			'plugin.syncing' => '正在同步插件...',
			'plugin.syncSuccess' => '同步成功',
			'plugin.syncFailed' => ({required Object error}) => '同步失敗： ${error}',
			'plugin.updateSubtitle' => '透過網路 URL 或本機檔案手動重新安裝目前插件',
			'plugin.updateFromNetwork' => '從網路安裝',
			'plugin.updateFromLocal' => '從本機安裝',
			'plugin.updateChooseSource' => '選擇安裝方式',
			'plugin.updating' => '正在更新插件...',
			'plugin.updateSuccess' => '更新成功',
			'plugin.updateFailed' => ({required Object error}) => '更新失敗： ${error}',
			'plugin.uuidMismatch' => '插件 id 不一致，無法安裝',
			'plugin.currentVersion' => ({required Object version}) => '目前版本 ${version}',
			'plugin.alreadyLatest' => '已是最新版本',
			'plugin.settingsBackup' => '設定備份與還原',
			'plugin.settingsBackupSubtitle' => '匯出或匯入插件的設定與儲存資料',
			'plugin.exportSettings' => '匯出設定',
			'plugin.exportSettingsSubtitle' => '匯出插件儲存的資料、ID 與版本號',
			'plugin.exportSettingsSuccess' => '插件設定匯出成功',
			'plugin.exportSettingsSavedTo' => ({required Object path}) => '已儲存至：${path}',
			'plugin.exportSettingsFailed' => ({required Object error}) => '匯出插件設定失敗：${error}',
			'plugin.importSettings' => '匯入設定',
			'plugin.importSettingsSubtitle' => '從備份檔案還原插件設定與儲存資料',
			'plugin.importSettingsConfirmTitle' => '匯入插件設定',
			'plugin.importSettingsOverwriteWarning' => '匯入設定將會覆蓋目前插件先前儲存的所有資料，是否繼續？',
			'plugin.importSettingsIdMismatchWarning' => ({required Object importedId, required Object currentId}) => '插件 ID 不一致：檔案為 ${importedId}，目前為 ${currentId}。',
			'plugin.importSettingsVersionMismatchWarning' => ({required Object importedVersion, required Object currentVersion}) => '插件版本不一致：檔案為 ${importedVersion}，目前為 ${currentVersion}。',
			'plugin.importSettingsInvalidFile' => '無效的插件設定檔案',
			'plugin.importSettingsSuccess' => '插件設定匯入成功',
			'plugin.importSettingsFailed' => ({required Object error}) => '匯入插件設定失敗：${error}',
			'gestureLock.gestureTitle' => '手勢解鎖',
			'gestureLock.gestureHint' => '請繪製手勢密碼',
			'gestureLock.pinTitle' => '輸入 PIN',
			'gestureLock.pinHint' => '請輸入重設 PIN',
			'gestureLock.atLeast4Points' => '至少連接 4 個點',
			'gestureLock.confirmGesture' => '請再次繪製以確認',
			'gestureLock.gestureNotMatch' => '兩次繪製不一致',
			'gestureLock.setSuccess' => '設定成功',
			'gestureLock.forgotPassword' => '忘記密碼',
			'gestureLock.incorrectPassword' => '手勢密碼不正確，請重試',
			'gestureLock.resetPin' => '重設 PIN',
			'gestureLock.pin' => 'PIN',
			'gestureLock.pinDescription' => 'PIN 可用於重設手勢密碼，忘記手勢密碼與 PIN 後將無法進入軟體，請妥善保管 PIN',
			'gestureLock.pinMinLength' => 'PIN 需至少 4 位數',
			'gestureLock.pinNotMatch' => '兩次輸入的 PIN 不一致',
			'gestureLock.pinIncorrect' => 'PIN 不正確，請重試',
			'gestureLock.appLocked' => 'App已鎖定',
			'gestureLock.verifyToUnlock' => '請先完成手勢驗證',
			_ => null,
		} ?? switch (path) {
			'gestureLock.resetGesturePassword' => '重設手勢密碼',
			'gestureLock.resetPinHint' => '請輸入設定時儲存的重設 PIN',
			'gestureLock.passwordCleared' => '密碼已清除，請重新設定',
			'gestureLock.setupHintFirst' => '請連線至少 4 個點',
			'gestureLock.setupHintConfirm' => '請再次繪製相同手勢',
			'gestureLock.setupErrorMinPoints' => '至少連接 4 個點',
			'gestureLock.setupErrorMismatch' => '兩次手勢不一致，請重新設定',
			'gestureLock.pinHintMinDigits' => '至少 4 位數',
			'appBootstrap.initializing' => '初始化中...',
			'appBootstrap.verifyGesture' => '請驗證手勢密碼',
			'appBootstrap.pinVerifyFailed' => 'PIN 驗證未通過',
			'appBootstrap.unlockCancelled' => '已取消解鎖',
			'appBootstrap.enteringApp' => '驗證成功，正在進入 App',
			'comments.retry' => '重試',
			'comments.noComments' => '尚無留言',
			'comments.loadMore' => '載入更多',
			'comments.collapseReplies' => '收合回覆',
			'comments.replyCount' => ({required Object count}) => '${count} 則回覆',
			'comments.noReplies' => '尚無回覆',
			'comments.loadMoreReplies' => '載入更多回覆',
			'comments.postComment' => '發表留言',
			'comments.postCommentHint' => '輸入留言內容',
			'comments.postReply' => '回覆留言',
			'comments.postReplyHint' => '輸入回覆內容',
			'comments.cancel' => '取消',
			'comments.confirm' => '確認',
			'comments.postSuccess' => '發表成功',
			'comments.postFailed' => ({required Object error}) => '發表失敗： ${error}',
			'comments.anonymous' => '匿名使用者',
			'cache.title' => '快取設定',
			'cache.currentCache' => '目前快取',
			'cache.clearCache' => '清除快取',
			'cache.clearCacheConfirm' => '確定要清除所有快取檔案嗎？此操作無法復原。',
			'cache.cleared' => '快取已清除',
			'cache.clearFailed' => '清除失敗',
			'cache.cacheSize' => '快取大小',
			'cache.recalculate' => '重新計算',
			'cache.manualClear' => '手動清除快取',
			'cache.manualClearSubtitle' => '立即刪除所有快取檔案',
			'cache.clear' => '清理',
			'cache.cacheLimit' => '快取限制',
			'cache.sizeLimit' => '快取上限',
			'cache.sizeLimitSubtitle' => '達到上限後將自動清除舊快取',
			'cache.autoClean' => '自動清除快取',
			'cache.autoCleanSubtitle' => '關閉後將不再自動清除任何快取',
			'cache.calculating' => '計算中...',
			'cache.calculateFailed' => '計算失敗',
			'dataBackup.serverExportHint' => '完整 C/S 模式下備份由伺服器端匯出（JSON）',
			'dataBackup.serverImportHint' => '選擇伺服器端匯出的 .json 備份檔案',
			'dataBackup.webDownloadStarted' => '已開始下載備份檔案',
			'dataBackup.webDownloadFailed' => '瀏覽器下載失敗',
			'dataBackup.serverImportConfirm' => '將從備份還原伺服器端資料，目前資料會被覆蓋。',
			'dataBackup.serverImportSuccess' => '伺服器端資料已還原',
			'dataBackup.title' => '資料匯入/匯出',
			'dataBackup.exportSection' => '匯出',
			'dataBackup.importSection' => '匯入',
			'dataBackup.includeDownloads' => '包含下載的漫畫',
			'dataBackup.includeDownloadsSubtitle' => '匯出時一併打包已下載的漫畫檔案',
			'dataBackup.exportData' => '匯出資料',
			'dataBackup.exportDataSubtitle' => '將設定與資料打包為 zip',
			'dataBackup.importData' => '匯入資料',
			'dataBackup.importDataSubtitle' => '從 zip 檔案還原資料',
			'dataBackup.selectExportDirFailed' => '選擇匯出目錄失敗',
			'dataBackup.exporting' => '正在匯出，請稍候…',
			'dataBackup.exportSuccess' => '匯出成功',
			'dataBackup.savedTo' => ({required Object path}) => '已儲存到：${path}',
			'dataBackup.exportShareHint' => '請在彈出的分享選單中選擇「儲存到檔案」以儲存備份。',
			'dataBackup.exportFailed' => '匯出失敗',
			'dataBackup.processingBackup' => '正在處理備份檔案…',
			'dataBackup.selectBackupFailed' => '選擇備份檔案失敗',
			'dataBackup.readingBackup' => '正在讀取備份資訊…',
			'dataBackup.readBackupFailed' => '讀取備份失敗',
			'dataBackup.importing' => '正在匯入，請稍後…',
			'dataBackup.importFailed' => '匯入失敗',
			'dataBackup.importTitle' => '匯入資料',
			'dataBackup.importConfirm' => '匯入將覆蓋目前 App內的所有資料，要繼續嗎？',
			'dataBackup.includesDownloadsWarning' => '該備份包含下載的漫畫檔案，匯入時會先刪除本機現有的下載檔案。',
			'dataBackup.versionMismatch' => '版本不一致，資料匯入可能會發生問題，要繼續嗎？',
			'dataBackup.exportedVersion' => ({required Object version}) => '匯出資料版本：${version}',
			'dataBackup.currentVersion' => ({required Object version}) => '目前 App版本：${version}',
			'dataBackup.kContinue' => '繼續',
			'dataBackup.importSuccess' => '匯入成功',
			'dataBackup.restartPrompt' => '資料匯入成功，請重新啟動 App以生效。',
			'webdavSync.title' => '雲端同步設定',
			'webdavSync.serviceTitle' => ({required Object service}) => '${service} 同步設定',
			'webdavSync.noneTip' => '請先在設定中選擇同步服務，再回到這裡填寫設定。',
			'webdavSync.deleteConfig' => '刪除設定',
			'webdavSync.testAndSave' => '測試連線並儲存',
			'webdavSync.faq' => '常見問題',
			'webdavSync.webdavHost' => 'WebDAV 位址',
			'webdavSync.username' => '帳號',
			'webdavSync.password' => '密碼',
			'webdavSync.s3Endpoint' => '服務位址(Endpoint)',
			'webdavSync.s3EndpointHint' => '如： s3.amazonaws.com',
			'webdavSync.s3AccessKey' => 'Access Key',
			'webdavSync.s3SecretKey' => 'Secret Key',
			'webdavSync.s3Bucket' => '儲存貯體名稱 (Bucket)',
			'webdavSync.s3Region' => '區域(Region)（可選）',
			'webdavSync.s3Port' => '連接埠（可選）',
			'webdavSync.useSsl' => '使用 HTTPS/SSL',
			'webdavSync.pathStyle' => '路徑樣式 (Path-Style)',
			'webdavSync.pathStyleSubtitle' => '自行架設 MinIO 通常需要開啟此選項',
			'webdavSync.connectingWebdav' => '正在連接 WebDAV 伺服器...',
			'webdavSync.webdavConnected' => 'WebDAV 連線成功，已儲存設定。',
			'webdavSync.webdavConnectFailed' => ({required Object error}) => '連線失敗，請檢查網路連線或 WebDAV 位址是否正確。\n${error}',
			'webdavSync.invalidPort' => '連接埠格式不正確，請輸入 0-65535 的數字。',
			'webdavSync.connectingS3' => '正在連接 S3 服務...',
			'webdavSync.s3Connected' => 'S3 連線成功，已儲存設定。',
			'webdavSync.s3ConnectFailed' => ({required Object error}) => '連線失敗，請檢查 S3 設定是否正確。\n${error}',
			'webdavSync.close' => '關閉',
			'webdavSync.success' => '成功',
			'webdavSync.error' => '錯誤',
			'webdavSync.faqMarkdown' => '### 可以同步哪些內容？\n- 目前同步嗶咔瀏覽紀錄、禁漫收藏和禁漫歷史。\n\n### WebDAV 如何設定？\n- 填寫 WebDAV 位址、帳號、密碼，點選測試連線並儲存即可。\n\n### S3 如何設定？\n- Endpoint 範例：`s3.amazonaws.com`、`s3.filebase.com`、`play.min.io`。\n- 如果是自行架設 MinIO，可填寫自訂連接埠，必要時關閉 SSL。\n\n### 自動同步間隔是多久？\n- 每 5 分鐘自動同步一次。\n\n### 如何手動觸發一次同步？\n- 在同步設定頁面測試連線並儲存後會觸發一次同步。\n- 或在設定中切換一次自動同步開關。',
			'realSr.title' => '圖片超解析度（實驗性）',
			'realSr.unlimited' => '不限制',
			'realSr.modelDownloadFailed' => '模型下載失敗',
			'realSr.generalSection' => '一般',
			'realSr.autoUpscaleSection' => '自動超解析度',
			'realSr.autoUpscale' => '自動超解析度',
			'realSr.autoUpscaleSubtitleUnavailable' => '模型未下載，開啟後無法自動超解析度',
			'realSr.autoUpscaleSubtitleAvailable' => '下載或載入圖片時自動呼叫超解析度',
			'realSr.conditionSection' => '超解析度條件',
			'realSr.resolutionThreshold' => '解析度門檻值',
			'realSr.resolutionThresholdSubtitle' => '僅當圖片寬度小於該值時才自動超解析度',
			'realSr.performanceSection' => '效能',
			'realSr.concurrency' => '同時處理數量',
			'realSr.concurrencySubtitle' => '高階顯示卡可適當提高，行動裝置或效能較低時不建議設定高於 1 的同時處理數量',
			'realSr.tileSize' => '圖塊大小',
			'realSr.tileSizeSubtitle' => '遇到當機可設定較小值，0為不分割圖塊，桌面版可嘗試設定為0',
			'realSr.ohosUseCpu' => '使用 CPU 超解析度',
			'realSr.ohosUseCpuSubtitle' => '預設使用 Vulkan GPU 加速，如果超解析度時出現閃退可以開啟此開關',
			'realSr.modelSection' => '模型',
			'realSr.model' => '模型',
			'realSr.modelSubtitle' => '切換模型系列會重設對應的變體選項',
			'realSr.noiseLevel' => '降噪等級',
			'realSr.noiseLevelSubtitle' => '該選項依所選模型而定',
			'realSr.blockInfo' => '圖塊資訊',
			'realSr.blockInfoTooltip' => 'blockSize 是模型輸入尺寸，包含反射邊距；\n內容區塊 = blockSize - 2×shrinkSize，才是真正拼合輸出的區域。',
			'realSr.blockInfoFormat' => ({required Object contentSize, required Object blockSize, required Object shrinkSize}) => '內容區塊 ${contentSize}×${contentSize}，模型輸入 ${blockSize}×${blockSize}（含 ${shrinkSize}px 反射邊距）',
			'realSr.androidSuperResolution' => 'Android 超解析度',
			'realSr.androidSuperResolutionSubtitle' => '目前使用 waifu2x upconv 動畫風格模型，2 倍放大',
			'realSr.desktopStrategy' => '超解析度策略',
			'realSr.desktopStrategySubtitle' => '效率優先使用 waifu2x，品質優先使用 Real-CUGAN',
			'realSr.desktopNoiseLevel' => '降噪等級',
			'realSr.desktopNoiseLevelSubtitle' => '保守適合普通漫畫，降噪等級越高塗抹感越強',
			'realSr.modelManagementSection' => '模型管理',
			'realSr.downloadingModel' => '正在下載模型',
			'realSr.modelReady' => '模型已就緒',
			'realSr.redownload' => '重新下載',
			'realSr.deleteModel' => '刪除模型',
			'realSr.deleteModelConfirm' => '確定要刪除已下載的超解析度模型嗎？刪除後需要重新下載才能使用。',
			'realSr.modelDeleted' => '模型已刪除',
			'realSr.modelDeleteFailed' => '模型刪除失敗',
			'realSr.modelNotDownloaded' => '模型未下載',
			'realSr.modelNotDownloadedSubtitle' => '使用超解析度前需要先下載模型',
			'realSr.downloadModel' => '下載模型',
			'realSr.manualDownload' => '手動下載模型',
			'realSr.manualDownloadUnsupported' => '目前平台不支援手動下載超解析度模型',
			'realSr.openDownloadUrl' => '開啟連結',
			'realSr.openDownloadUrlFailed' => '開啟連結失敗',
			'realSr.importModel' => '匯入模型壓縮檔',
			'realSr.importModelSubtitle' => '選擇手動下載的 7z 壓縮檔，匯入時會驗證格式與模型內容',
			'realSr.importModelAction' => '選擇檔案',
			'realSr.modelImportSuccess' => '模型匯入成功',
			'realSr.modelImportFailed' => '模型匯入失敗',
			'realSr.modeEfficiency' => '效率優先',
			'realSr.modeQuality' => '品質優先',
			'realSr.noiseConservative' => '保守',
			'realSr.noise0' => '無降噪',
			'realSr.noise1' => '降噪 1',
			'realSr.noise2' => '降噪 2',
			'realSr.noise3' => '降噪 3',
			'realSr.variantWaifu2xAnime' => 'waifu2x upconv 動漫',
			'realSr.variantRealCuganDenoise' => ({required Object noise}) => 'Real-CUGAN 降噪 ${noise}',
			'realSr.coremlSpeed' => '速度優先 (waifu2x)',
			'realSr.coremlQuality' => '品質優先 (Real-CUGAN)',
			'realSr.coremlNoise0' => '降噪 0',
			'realSr.coremlNoDenoise' => '無降噪',
			'realSr.coremlInputHint' => '輸入圖片絕對路徑或 asset 路徑',
			'realSr.coremlStartUpscale' => '開始超解析度',
			'realSr.coremlStatusFillInput' => '請填寫輸入圖片路徑',
			'realSr.coremlStatusNoModelFile' => '目前模型系列沒有可用的模型檔案',
			'realSr.coremlStatusPreparing' => '正在準備資源...',
			'realSr.coremlStatusUpscaling' => '正在超解析度...',
			'realSr.coremlStatusDone' => ({required Object outputPath, required Object size}) => '完成\n${outputPath}\nsize: ${size} bytes',
			'realSr.coremlStatusFailed' => ({required Object error}) => '失敗： ${error}',
			'realSr.coremlModelOption' => '模型選項（降噪等級）',
			'realSr.coremlGeneralOption' => '一般選項（放大倍率）',
			'realSr.coremlTileInfo' => '圖塊資訊',
			'about.title' => '關於 App',
			'about.version' => ({required Object version}) => '版本號： ${version}',
			'about.loading' => '載入中...',
			'about.fetchFailed' => '取得失敗',
			'about.networkError' => '網路錯誤',
			'about.projectAddress' => '專案連結',
			'about.projectAddressDesc' => '喜歡這個專案嗎？點個 Star 支持一下吧！',
			'about.projectLink' => '前往 GitHub 倉庫 (breeze-project-org/Breeze) ⭐',
			'about.contact' => '聯絡方式',
			'about.contactDesc' => '有任何想法或問題，歡迎來找我聊聊~',
			'about.telegramDesc' => 'Telegram 交流群組',
			'about.matrixDesc' => '不需手機號碼即可註冊，與 Telegram 群組訊息互通',
			'about.feedback' => '回報與建議',
			'about.feedbackDesc' => '發現 Bug 或有新的想法？',
			'about.feedbackLink' => '在 GitHub Issues 中提出',
			'about.contributors' => '貢獻者',
			'about.contributorsCount' => ({required Object count}) => '${count}人',
			'about.contributionsTooltip' => ({required Object login, required Object count}) => '${login} (${count} 次提交)',
			'about.disclaimer' => '免責宣告',
			'about.disclaimerTitle' => '開源專案免責宣告',
			'about.disclaimerItem1Title' => '1. 專案性質與宣告',
			'about.disclaimerItem1Content' => '本專案為開源軟體，由本人獨立開發並維護。專案以「原樣」形式提供，開發者不對專案的功能完整性、穩定性、安全性或適用性作出任何明示或暗示的擔保。',
			'about.disclaimerItem2Title' => '2. 責任限制',
			'about.disclaimerItem2Content' => '開發者對因使用、修改或散布本專案（包括但不限於直接使用、二次開發或整合至其他專案）而導致的任何直接、間接、特殊、附帶或後果性損害不承擔任何責任。這些損害可能包括但不限於資料遺失、裝置損壞、業務中斷、利潤損失或其他經濟損失。',
			'about.disclaimerItem3Title' => '3. 使用者責任',
			'about.disclaimerItem3Content' => '使用者在使用本專案時，應自行評估其適用性並承擔所有風險。使用者須確保其使用行為符合所在國家或地區的法律法規及道德規範。開發者不對使用者因違反法律法規或不當使用本專案而導致的任何後果負責。',
			'about.disclaimerItem4Title' => '4. 第三方依賴與資源',
			'about.disclaimerItem4Content' => '本專案可能依賴或引用第三方函式庫、工具、服務或其他資源。開發者不對這些第三方資源的內容、功能、安全性或合法性負責。使用者應自行評估並承擔使用第三方資源的風險。',
			'about.disclaimerItem5Title' => '5. 無擔保宣告',
			'about.disclaimerItem5Content' => '開發者明確宣告不對本專案提供任何形式的擔保，包括但不限於：適銷性擔保；特定用途適用性擔保；不侵犯第三方權利擔保；無錯誤或無中斷執行擔保。',
			'about.disclaimerItem6Title' => '6. 專案修改與終止',
			'about.disclaimerItem6Content' => '開發者保留隨時修改、暫停或終止本專案的權利，且不需提前通知使用者。開發者不對因專案修改、暫停或終止而導致的任何後果負責。',
			'about.disclaimerItem7Title' => '7. 貢獻者責任',
			'about.disclaimerItem7Content' => '如果本專案接受外部貢獻，貢獻者的行為僅代表其個人立場，不代表開發者的觀點或立場。開發者對貢獻者的行為及其貢獻內容不承擔責任。',
			'about.disclaimerItem8Title' => '8. 法規遵循',
			'about.disclaimerItem8Content' => '使用者在使用本專案時，應確保其行為符合所在國家或地區的法律法規。開發者不對使用者因違反法律法規而導致的任何後果負責。',
			'about.disclaimerImportant' => '重要提醒',
			'about.disclaimerImportantContent' => '在使用本專案之前，請仔細閱讀並理解本免責宣告。如果您不同意本宣告的任何條款，請立即停止使用本專案。繼續使用本專案即表示您已閱讀、理解並同意本免責宣告的全部內容。',
			'about.checkUpdate' => '檢查更新',
			'about.alreadyLatest' => '已是最新版本',
			'about.updateAvailable' => '發現新版本',
			'about.license' => '開源授權',
			'about.privacy' => '隱私政策',
			'oldHome.title' => '首頁',
			'oldHome.search' => '搜尋',
			'oldHome.hotSearch' => '熱門搜尋',
			'oldHome.navigation' => '導覽',
			'oldHome.recommend' => '推薦',
			'oldHome.latest' => '最新',
			'oldHome.cloudFavorite' => '雲端收藏',
			'oldHome.list' => '清單',
			'oldHome.function' => '功能',
			'oldHome.close' => '關閉',
			'oldHome.loadFailedRetry' => '載入失敗，請重試。',
			'oldHome.loadSectionFailed' => ({required Object title, required Object error}) => '載入 ${title} 失敗\n${error}',
			'oldHome.empty' => '尚無內容',
			'oldHome.loadMoreFailed' => '載入更多失敗，點選重試',
			'oldHome.loadMore' => '點選載入更多',
			'oldHome.noMore' => '沒有更多內容了',
			'more.common' => '常用',
			'more.others' => '其他',
			'more.downloadTasks' => '下載任務',
			'more.sync' => '同步',
			'more.comicFollow' => '追蹤更新',
			'more.changelog' => '更新紀錄',
			'more.newBadge' => '新',
			'search.title' => '搜尋',
			'search.searchHint' => '搜尋...',
			'search.selectSource' => '選擇漫畫來源',
			'search.advancedSearchNotSupported' => '目前插件不支援高階搜尋',
			'search.advancedSearchOptions' => '高階搜尋選項',
			'search.notSelected' => '未選擇',
			'search.selectedCount' => ({required Object count}) => '已選擇 ${count} 項',
			'search.history' => '搜尋紀錄',
			'search.clearHistory' => '清除紀錄',
			'search.newestFirst' => '目前：最新搜尋在前',
			'search.oldestFirst' => '目前：最早搜尋在前',
			'search.descending' => '時間由新到舊',
			'search.ascending' => '時間由舊到新',
			'search.noHistory' => '尚無搜尋紀錄',
			'search.noMatchingHistory' => '沒有符合的搜尋紀錄',
			'search.tipsTitle' => '🔍 搜尋技巧',
			'search.exactSearchTitle' => '精準搜尋（同時滿足）',
			'search.exactSearchExample' => '全彩（空格）+人妻',
			'search.exactSearchDesc' => '顯示同時包含這兩個標籤的結果',
			'search.excludeSearchTitle' => '排除搜尋（排除某類）',
			'search.excludeSearchExample' => '全彩（空格）-人妻',
			'search.excludeSearchDesc' => '顯示"全彩"但排除含"人妻"的結果',
			'search.fuzzySearchTitle' => '模糊搜尋（包含任一）',
			'search.fuzzySearchExample' => '全彩（空格）人妻',
			'search.fuzzySearchDesc' => '顯示包含任一關鍵字的結果',
			'search.selectCategory' => '選擇分類',
			'search.dataSource' => '資料來源',
			'search.selectSourceTooltip' => '選擇漫畫來源',
			'search.hasResults' => '有結果',
			'search.showErrors' => '顯示錯誤',
			'search.resultCount' => ({required Object count}) => '${count} 條',
			'search.noResults' => '無結果',
			'search.loadFailedForSource' => ({required Object source}) => '${source} 載入失敗',
			'discover.title' => '發現',
			'discover.search' => '搜尋',
			'discover.settings' => '設定',
			'discover.pluginManagement' => '插件管理',
			'discover.customOrder' => '自訂插件順序',
			'discover.resetOrder' => '還原預設順序',
			'discover.noPlugins' => '尚無可用插件，去插件商店安裝一個吧~',
			'discover.pluginStore' => '插件商店',
			'discover.browseInstall' => '瀏覽安裝',
			'discover.noPluginForSearch' => '尚無可用插件，無法搜尋',
			'discover.pluginInfoLoadFailed' => ({required Object error}) => '插件資訊載入失敗： ${error}',
			'discover.pluginCapability' => '插件功能',
			'discover.disabled' => '已關閉',
			'discover.unnamed' => '未命名',
			'discover.pluginEnableFailed' => ({required Object error}) => '插件啟用失敗： ${error}',
			'discover.pluginCloseFailed' => ({required Object error}) => '插件關閉失敗： ${error}',
			'discover.pluginDebugLoadFailed' => ({required Object error}) => '插件除錯載入失敗，已改用資料庫： ${error}',
			'searchResult.enterPageNumber' => '輸入頁碼',
			'searchResult.pleaseEnterNumber' => '請輸入數字',
			'searchResult.returnToTop' => '回到頂部',
			'searchResult.jumpToPage' => '前往頁面',
			'searchResult.jump' => '前往',
			'searchResult.retry' => '點選重試',
			'searchResult.bookmarkAdd' => '新增書籤',
			'searchResult.bookmarkPickBanner' => '點選一個封面作為書籤位置（滑動已暫停）',
			'searchResult.bookmarkAdded' => '書籤已新增',
			'searchResult.bookmarkPickNone' => '請先點選一個封面',
			'searchResult.bookmarkPickNoResult' => '目前沒有搜尋結果，無法新增書籤',
			'searchBookmark.title' => '搜尋書籤',
			'searchBookmark.empty' => '尚無搜尋書籤',
			'searchBookmark.emptyHint' => '去搜尋結果頁面點右下角按鈕新增一個吧',
			'searchBookmark.filteredEmpty' => '目前篩選條件下沒有書籤',
			'searchBookmark.filteredEmptyHint' => '換個篩選條件試試，或去搜尋結果頁面新增',
			'searchBookmark.filter' => '篩選',
			'searchBookmark.sort' => '排序',
			'searchBookmark.source' => '圖源',
			'searchBookmark.sortNewest' => '最新在前',
			'searchBookmark.sortOldest' => '最早在前',
			'searchBookmark.deselectAll' => '取消全選',
			'searchBookmark.jumped' => ({required Object page}) => '已前往第 ${page} 頁',
			'searchBookmark.anchorMissing' => ({required Object page}) => '錨點不在該頁，已定位至第 ${page} 頁',
			'searchBookmark.probePages' => '向後搜尋頁數',
			'searchBookmark.probePagesSubtitle' => '前往後錨點不在本頁時，向後最多翻幾頁找（再向前找 1 頁）',
			'searchBookmark.deleted' => '書籤已刪除',
			'comicList.defaultTitle' => '漫畫清單',
			'comicList.missingSource' => '缺少插件來源，無法載入清單',
			'comicList.reload' => '重新載入',
			'comicList.loadFailedRetry' => '載入失敗，請重試。',
			'comicList.nothingHere' => '什麼都沒有',
			'comicList.filter' => '篩選',
			'comicList.subCategory' => '子分類',
			'comicList.levelCategory' => ({required Object level}) => '第${level}級分類',
			'comicList.missingListConfig' => '缺少清單請求設定',
			'comicList.missingFnPath' => '清單請求缺少 fnPath',
			'comicList.jumpToPage' => '前往頁面',
			'comicList.currentPage' => ({required Object page}) => '目前第 ${page} 頁',
			'comicList.jumpPageHint' => '輸入目標頁碼',
			'comicList.invalidPageNumber' => '請輸入大於 0 的頁碼',
			'comicEntry.updatedAt' => ({required Object time}) => '更新： ${time}',
			'comicEntry.finished' => '完結',
			'comicEntry.ongoing' => '連載中',
			'comicEntry.likes' => ({required Object count}) => '喜歡 ${count}',
			'comicEntry.views' => ({required Object count}) => '瀏覽 ${count}',
			'comicEntry.deleteFavorite' => '刪除收藏',
			'comicEntry.deleteFavoriteConfirm' => ({required Object title}) => '確定要刪除（${title}）的收藏紀錄嗎？',
			'comicEntry.deleteHistory' => '刪除瀏覽紀錄',
			'comicEntry.deleteHistoryConfirm' => ({required Object title}) => '確定要刪除（${title}）的瀏覽紀錄嗎？',
			'comicEntry.deleteDownload' => '刪除下載紀錄',
			'comicEntry.deleteDownloadConfirm' => ({required Object title}) => '確定要刪除（${title}）的下載紀錄及檔案嗎？',
			'comicEntry.deleteFailed' => '刪除失敗',
			'comicFollow.title' => '追蹤更新',
			'comicFollow.loadFailed' => ({required Object result}) => '載入失敗：${result}',
			'comicFollow.empty' => '尚無追蹤更新漫畫',
			'comicFollow.emptyHint' => '在漫畫詳細資訊頁點選追蹤更新按鈕即可加入',
			'comicFollow.unfollow' => '取消追蹤更新',
			'comicFollow.unfollowConfirm' => ({required Object title}) => '確定不再追蹤更新《${title}》嗎？',
			'comicFollow.unfollowed' => '已取消追蹤更新',
			'comicFollow.all' => '全部',
			'comicFollow.unread' => '有更新未讀',
			'comicFollow.sort' => '排序',
			'comicFollow.lastRead' => '最後閱讀',
			'comicFollow.lastUpdate' => '最近檢查',
			'comicFollow.checkTime' => ({required Object time}) => '檢查時間：${time}',
			'comicFollow.notRead' => '尚未閱讀',
			'comicFollow.lastReadChapter' => ({required Object chapter}) => '讀到：${chapter}',
			'comicFollow.latestChapter' => ({required Object count, required Object chapter}) => '最新：${count} 話 / ${chapter}',
			'comicFollow.noUnread' => '尚無有更新未讀內容',
			'comicFollow.showAll' => '顯示全部',
			'comicFollow.latestChapterFailed' => '最新章節取得失敗',
			'comicFollow.newChapters' => ({required Object diff, required Object total}) => '新增 ${diff} 話，共 ${total} 話',
			'comicFollow.newUnreadChapters' => ({required Object diff, required Object total}) => '新增 ${diff} 話未閱讀，共 ${total} 話',
			'comicFollow.latestCount' => ({required Object count}) => '最新 ${count} 話',
			'comicFollow.fetchFailed' => '取得失敗',
			'comicFollow.newChaptersShort' => ({required Object diff}) => '新增 ${diff} 話',
			'comicFollow.newUnreadChaptersShort' => ({required Object diff}) => '新增 ${diff} 話未閱讀',
			'comicFollow.update' => '更新',
			'comicFollow.retry' => '重試',
			'comicFollow.readProgress' => ({required Object read, required Object total}) => '已看 ${read} / 共 ${total} 話',
			'comicFollow.readProgressUnknown' => ({required Object total}) => '共 ${total} 話',
			'comicFollow.updatedJustNow' => '剛剛檢查',
			'comicFollow.updatedMinutesAgo' => ({required Object minutes}) => '${minutes} 分鐘前檢查',
			'comicFollow.updatedHoursAgo' => ({required Object hours}) => '${hours} 小時前檢查',
			'comicFollow.updatedDaysAgo' => ({required Object days}) => '${days} 天前檢查',
			'comicFollow.lastReadJustNow' => '剛剛讀過',
			'comicFollow.lastReadMinutesAgo' => ({required Object minutes}) => '${minutes} 分鐘前讀過',
			'comicFollow.lastReadHoursAgo' => ({required Object hours}) => '${hours} 小時前讀過',
			'comicFollow.lastReadDaysAgo' => ({required Object days}) => '${days} 天前讀過',
			'comicFollow.checkFailedTapRetry' => '檢查失敗，點選重試',
			'comicFollow.unreadCountBadge' => ({required Object count}) => '${count} 話未讀',
			'comicFollow.markAllReadHint' => '全部標為已讀',
			'comicFollow.markAllReadDone' => '已全部標為已讀',
			'comicFollow.updateChannelName' => '漫畫更新提醒',
			'comicFollow.updateChannelDesc' => '追蹤更新漫畫檢查到新章節時推播',
			'comicFollow.updateTitle' => '追蹤的漫畫有更新',
			'comicFollow.updatedComicsSingle' => '有 1 部漫畫更新',
			'comicFollow.updatedComicsMultiple' => ({required Object count}) => '有 ${count} 部漫畫更新',
			'searchSubscription.title' => '搜尋訂閱',
			'searchSubscription.comicFollowTab' => '漫畫追蹤更新',
			'searchSubscription.loadFailed' => ({required Object result}) => '載入失敗：${result}',
			'searchSubscription.empty' => '尚無搜尋訂閱',
			'searchSubscription.emptyHint' => '在搜尋結果頁面開啟右下角選單，選擇「訂閱此搜尋」即可加入',
			'searchSubscription.all' => '全部',
			'searchSubscription.unread' => '有更新未讀',
			'searchSubscription.noUnread' => '尚無已更新未讀訂閱',
			'searchSubscription.showAll' => '顯示全部',
			'searchSubscription.sortRecentCheck' => '最近檢查',
			'searchSubscription.sortRecentUpdate' => '最近更新',
			'searchSubscription.sortSubscribed' => '訂閱時間',
			'searchSubscription.checkTime' => ({required Object time}) => '檢查時間：${time}',
			'searchSubscription.neverChecked' => '尚未檢查',
			'searchSubscription.refreshHint' => '重新整理檢查',
			'searchSubscription.checkDone' => '已檢查，尚無更新',
			'searchSubscription.markAllReadHint' => '全部標為已讀',
			'searchSubscription.markAllReadDone' => '已全部標為已讀',
			'searchSubscription.checkFailedTapRetry' => '檢查失敗，點選重試',
			'searchSubscription.retry' => '重試',
			'searchSubscription.updatedBadge' => '有更新',
			'searchSubscription.updateBadge' => '更新',
			'searchSubscription.unreadCountBadge' => ({required Object count}) => '新增 ${count} 話',
			'searchSubscription.chapterUnit' => '話',
			'searchSubscription.checkedJustNow' => '剛剛檢查',
			'searchSubscription.checkedMinutesAgo' => ({required Object minutes}) => '${minutes} 分鐘前檢查',
			'searchSubscription.checkedHoursAgo' => ({required Object hours}) => '${hours} 小時前檢查',
			'searchSubscription.checkedDaysAgo' => ({required Object days}) => '${days} 天前檢查',
			'searchSubscription.deleteHint' => '刪除訂閱',
			'searchSubscription.deleteConfirm' => ({required Object title}) => '確定不再訂閱「${title}」嗎？',
			'searchSubscription.deleted' => '已取消訂閱',
			'searchSubscription.subscribe' => '訂閱此搜尋',
			'searchSubscription.unsubscribe' => '取消訂閱',
			'searchSubscription.subscribeSuccess' => '已訂閱此搜尋',
			'searchSubscription.subscribeEmptyPage' => '第 1 頁沒有可訂閱的漫畫，請先調整篩選條件',
			'searchSubscription.subscribeNoSource' => '目前搜尋缺少圖源，無法訂閱',
			'searchSubscription.subscribeFailed' => ({required Object error}) => '訂閱失敗：${error}',
			'searchSubscription.subscribeLoadingDetail' => '正在取得章節資訊…',
			'searchSubscription.subscribeDetailFallback' => '章節資訊取得失敗，已以 0 話訂閱',
			'searchSubscription.sortReminderTitle' => '訂閱前請確認排序',
			'searchSubscription.sortReminderBody' => '如果該圖源支援排序，請先把排序切換為「依時間由新到舊」。否則最新內容不一定排在第 1 頁，就檢查不到更新。',
			'searchSubscription.sortReminderCountdownHint' => ({required Object seconds}) => '請仔細閱讀（${seconds} 秒後可確認）',
			'searchSubscription.sortReminderCountdownLabel' => ({required Object seconds}) => '${seconds} s',
			'searchSubscription.updateChannelName' => '搜尋訂閱更新',
			'searchSubscription.updateChannelDesc' => '搜尋訂閱檢查到新內容時推播',
			'searchSubscription.updateTitle' => '搜尋訂閱有更新',
			'searchSubscription.updatedSingle' => '有 1 個搜尋訂閱更新',
			'searchSubscription.updatedMultiple' => ({required Object count}) => '有 ${count} 個搜尋訂閱更新',
			'changelog.title' => '更新紀錄',
			'changelog.loadFailed' => '載入失敗',
			'changelog.loadFailedWithError' => ({required Object error}) => '載入失敗： ${error}',
			'changelog.cannotOpenLink' => ({required Object url}) => '無法開啟連結： ${url}',
			'changelog.checkNetwork' => '載入失敗，請檢查網路',
			'changelog.retry' => '重試',
			'changelog.empty' => '尚無更新紀錄',
			'changelog.publishedAt' => ({required Object date}) => '發布於 ${date}',
			'changelog.viewInBrowser' => '在瀏覽器中檢視',
			'changelog.attachments' => '下載附件',
			'webview.title' => '網頁',
			'webview.cannotOpenLink' => ({required Object uri}) => '無法開啟連結： ${uri}',
			'webview.invalidLink' => '連結無效，無法開啟網頁',
			'webview.emptyLink' => '（空連結）',
			'webview.loadFailed' => '網頁載入失敗',
			'webview.retry' => '重試',
			'webview.openInExternalBrowser' => '外部瀏覽器開啟',
			'webview.windowClosed' => 'WebView 視窗已關閉',
			'webview.openedInExternalWindow' => '網頁已在獨立視窗中開啟',
			'webview.back' => '返回',
			'webview.closeWindow' => '關閉 WebView 視窗',
			'webview.loadError' => ({required Object error}) => '載入失敗（${error}）',
			'webview.httpErrorStatus' => ({required Object statusCode}) => '伺服器回傳異常狀態碼：${statusCode}',
			'oldRanking.bikaRanking' => '嗶咔排行榜',
			'oldRanking.jmRanking' => '禁漫排行榜',
			'oldRanking.switchSource' => '切換',
			'login.title' => '登入',
			'login.missingPluginId' => '缺少插件 ID，無法開啟登入頁面',
			'login.loadConfigFailed' => ({required Object error}) => '登入設定載入失敗： ${error}',
			'login.insufficientFields' => '插件回傳的登入欄位不足',
			'login.invalidCredentials' => '使用者名稱或密碼錯誤，請重新輸入',
			'login.configNotReady' => '登入設定尚未準備好，請稍後重試',
			'login.loggingIn' => '正在登入，請稍候...',
			'login.loginSuccess' => '登入成功',
			'login.loginFailed' => '登入失敗',
			'login.loginButton' => '登入',
			'login.retry' => '重試',
			'login.requiredFieldEmpty' => ({required Object label}) => '請填寫 ${label}',
			'login.loginNotSupported' => '該插件尚未支援新版登入頁面，請前往插件設定填寫帳號資訊',
			'login.captchaTapToRefresh' => '看不清？點選重新整理',
			'login.captchaLoading' => '驗證碼載入中...',
			'login.captchaLoadFailed' => '驗證碼載入失敗，點選重試',
			'login.sliderTitle' => '請完成拼圖驗證',
			'login.sliderHint' => '按住滑桿，拖曳完成拼圖',
			'login.sliderLoading' => '驗證題目載入中...',
			'login.sliderLoadFailed' => '驗證題目載入失敗，點選重試',
			'login.sliderVerifying' => '驗證中...',
			'login.sliderFailed' => '驗證失敗，請重試',
			'fontSetting.title' => '字型設定',
			'fontSetting.clear' => '清除',
			'fontSetting.hint' => '依字重分別選擇字型檔案。',
			'fontSetting.loadFailed' => '字型載入失敗',
			'fontSetting.cleared' => '已清除',
			'fontSetting.saved' => '已儲存',
			'fontSetting.allCleared' => '已清除',
			'fontSetting.noFileSelected' => '未選擇檔案',
			'fontSetting.clearFile' => '清除',
			'fontSetting.selectFile' => '選擇檔案',
			'fontSetting.sampleText' => 'Innovation in China 中國智造，慧及全球 0123456789',
			'download.title' => '下載任務',
			_ => null,
		} ?? switch (path) {
			'download.startDownload' => '開始下載',
			'download.selectChaptersPrompt' => '請選擇要下載的章節',
			'download.taskStarted' => '下載任務已啟動',
			'download.taskStartFailed' => ({required Object error}) => '下載任務啟動失敗，${error}',
			'download.queue' => '下載佇列',
			'download.noCompletedTasks' => '尚無已完成任務',
			'download.sortComicName' => '漫畫名稱',
			'download.clearCompletedConfirm' => '確定清除所有已完成的下載任務紀錄嗎？不會刪除書架中的漫畫或已下載的圖片。',
			'download.completedCleared' => '已清除已完成紀錄',
			'download.historyDisabledHint' => '已關閉保留下載紀錄，任務完成後將自動清除',
			'download.removeGroupRecords' => '移除該漫畫的紀錄',
			'download.noTasks' => '尚無下載任務',
			'download.downloading' => '正在下載',
			'download.pending' => ({required Object count}) => '等待中 (${count})',
			'download.selectedChapters' => ({required Object count}) => '已選擇 ${count} 章',
			'download.taskDeleted' => '已刪除任務',
			'download.deleteLastChapterContent' => '刪除目前章節後，會刪除下載紀錄，確定要刪除嗎？',
			'download.cancelTask' => '取消任務',
			'download.cancelTaskConfirm' => ({required Object comicName}) => '確定要取消下載 ${comicName} 嗎？',
			'download.cancelDownload' => '取消下載',
			'download.cancelAll' => '取消全部',
			'download.cancelAllConfirm' => ({required Object count}) => '確定要取消全部 ${count} 個下載任務嗎？已完成的章節不會被刪除。',
			'download.cancelGroup' => '取消該漫畫的全部任務',
			'download.cancelGroupConfirm' => ({required Object comicName, required Object count}) => '確定要取消 ${comicName} 的全部 ${count} 個下載任務嗎？已完成的章節不會被刪除。',
			'download.cancelSelectedConfirm' => ({required Object count}) => '確定要取消下載已選取的 ${count} 個章節嗎？',
			'download.tasksCancelled' => '已取消下載任務',
			'download.paused' => '已暫停',
			'download.completed' => '已完成',
			'download.failed' => '失敗',
			'download.startAll' => '全部開始',
			'download.pauseAll' => '全部暫停',
			'download.clearCompleted' => '清除已完成',
			'download.statusFetchingComicInfo' => '取得漫畫資訊中...',
			'download.statusDownloadingCover' => '下載封面中...',
			'download.statusFetchingChapterInfo' => '取得章節資訊中...',
			'download.statusFetchingChapterInfoProgress' => ({required Object completed, required Object total, required Object percent}) => '取得章節資訊中... (${completed}/${total}, ${percent}%)',
			'download.statusDownloadProgress' => ({required Object percent}) => '目前章節下載進度： ${percent}%',
			'download.statusDownloadProgressComplete' => '目前章節下載進度： 100%',
			'download.statusComicProgress' => ({required Object completedChapters, required Object totalChapters, required Object currentChapterCompletedImages, required Object currentChapterTotalImages}) => '漫畫進度： ${completedChapters}/${totalChapters} 章，目前章節： ${currentChapterCompletedImages}/${currentChapterTotalImages} 頁',
			'download.statusComicProgressChaptersOnly' => ({required Object completedChapters, required Object totalChapters}) => '漫畫進度： ${completedChapters}/${totalChapters} 章',
			'download.statusStartDownload' => '開始下載...',
			'download.statusWaiting' => '等待中',
			'download.statusCancelling' => '取消中...',
			'download.toastDownloadComplete' => ({required Object comicName}) => '${comicName} 下載完成',
			'download.toastDownloadFailed' => ({required Object comicName, required Object error}) => '${comicName} 下載失敗 ${error}',
			'download.toastTaskAlreadyExists' => ({required Object comicName}) => '${comicName} 任務已存在',
			'download.downloadChapters' => '下載章節',
			'download.batteryOptimizationHintTitle' => '確保背景下載正常',
			'download.batteryOptimizationHintBody' => '部分 Android 系統會在鎖定螢幕或切換至背景後限制連網，導致下載暫停。\n\n為了確保背景下載正常，建議在系統設定中關閉本 App 的電池最佳化（或設為「無限制／不受限制」），並允許自動啟動和背景執行。不同品牌入口不同，可在設定中搜尋「電池最佳化」「自動啟動」或「背景執行」；找不到時也可以搜尋對應品牌的操作步驟或詢問 AI。',
			'download.downloadedProgress' => ({required Object done, required Object total}) => '已下載 ${done} / ${total}',
			'download.allDownloaded' => '全部章節已下載',
			'download.noDownloadableChapters' => '沒有可下載的章節',
			'download.downloadNotAllowed' => '該漫畫不支援下載',
			'download.orderAscending' => '正序',
			'download.orderDescending' => '倒序',
			'download.chapterDownloading' => '下載中',
			'download.chapterQueued' => '佇列中',
			'download.chapterFailed' => '失敗',
			'download.chapterDownloaded' => '已下載',
			'download.nextWithCount' => ({required Object count}) => '下一步 (${count})',
			'download.selectTargetFolder' => '選擇下載資料夾',
			'download.fetchingComicDetail' => '取得漫畫資訊中...',
			'download.batchQueued' => ({required Object count}) => '已加入 ${count} 部漫畫的下載佇列',
			'download.taskQueued' => ({required Object count}) => '已加入 ${count} 章的下載佇列',
			'download.selectGroup' => '全選此分組',
			'download.deselectGroup' => '取消選取此分組',
			'download.groupChapterCount' => ({required Object count}) => '共 ${count} 章',
			'download.groupFailedCount' => ({required Object count}) => '失敗 ${count}',
			'download.notificationCompleteTitle' => '下載完成',
			'download.notificationFailedTitle' => '下載失敗',
			'foregroundTask.channelName' => '前景任務',
			'foregroundTask.channelDescription' => '用於下載保持運作與背景保持運作，保持 App在背景繼續執行',
			'foregroundTask.waitingForTask' => '等待下載任務中...',
			'foregroundTask.keepAliveRunning' => '正在保持背景執行',
			'foregroundTask.cancel' => '取消',
			'foregroundTask.notificationPermissionRequired' => '需要通知權限來啟動前景任務，請在系統彈出視窗中允許通知權限',
			'foregroundTask.cannotStartWithoutPermission' => '無法啟動前景任務：請先在系統設定中開啟通知權限',
			'foregroundTask.startFailed' => ({required Object error}) => '前景服務啟動失敗： ${error}',
			'notification.permissionRequired' => '請開啟通知權限',
			'notification.macPermissionRequired' => '請在系統設定中開啟通知權限',
			'web.nativeOnly' => '目前平台不支援',
			'web.nativeOnlyMessage' => ({required Object feature}) => '${feature} 僅在原生 App 提供，網頁版不提供此功能',
			'web.localFileUnsupported' => '瀏覽器無法存取本機檔案系統',
			'update.newVersion' => '發現新版本',
			'update.snoozeWeek' => '一週內不再提醒',
			'update.snoozeWeekSuccess' => '已設定：一週內不再提醒',
			'update.goToGitHub' => '前往 GitHub',
			'update.downloadInstall' => '下載安裝',
			'update.apkDownloadFailed' => '下載失敗，請稍後再試！',
			'update.installPermissionRequired' => '請授予安裝 App 權限！',
			'update.unknownArch' => '未知',
			'dialog.hideOrClose' => '隱藏至系統匣或關閉程式',
			'dialog.rememberChoice' => '記住我的選擇',
			_ => null,
		};
	}
}
