# ---------------------------------------------------------------------------
# gms_d1x.mk — Evolution-X 17 / d1x（Galaxy Note10 5G, Exynos9820）轻量化 GMS 档位
#
# 用法：设备树 product mk 继承完全量 GMS 之后调用
#     $(call inherit-product, vendor/gms/gms_d1x.mk)
#
# 设计：不新增仓库、不加包，只在已继承的 PRODUCT_PACKAGES 上做减法 ——
# 保留 Play 商店、Gemini、Google App、WebView、TTS、壁纸选择器、SetupWizard、
# GMS Core/GSF，以及电话框架依赖（Telecom / TeleService / ContactsProvider /
# MmsService）；电话、短信、联系人、时钟、相机、相册、浏览器、计算器、录音、
# 文件、天气、指南针、岛、桌面一律走 device/samsung/d1x 下真机验证过的 com.d1x APK。
#
# 与 device/samsung/d1x/gms-minimal.mk 内容同源（2026-11-29 抄入）。
# ---------------------------------------------------------------------------


PRODUCT_PACKAGES := $(filter-out \
    AiIconsPrebuilt_20260121 \
    AndroidAutoStubPrebuilt \
    Aperture \
    Etar \
    LineageSetupWizard \
    Recorder \
    Twelve \
    AndroidGlassesCoreStub \
    AvatarPickerGoogle \
    CalculatorGooglePrebuilt_85011599 \
    CalendarGooglePrebuilt \
    Calendar \
    Camera2 \
    CarrierLocation \
    CarrierMetrics \
    CbrsNetworkMonitor \
    Chrome \
    Chrome-Stub \
    Contacts \
    CrossDeviceAccessServicePrimary \
    CustomizationBundlePrebuiltFullVersion \
    DeskClock \
    DeviceIntelligenceNetworkPrebuiltAstrea \
    DevicePersonalizationAiAiPrebuiltPixel2026 \
    DevicePersonalizationPrebuiltPixel2020 \
    DevicePolicyPrebuilt-v10572820 \
    Dialer \
    Email \
    ExactCalculator \
    FamilySpacePrebuilt-v2026 \
    FilesPrebuilt \
    Flipendo \
    Gallery2 \
    GoogleCamera \
    GoogleContacts \
    GoogleDialer \
    GoogleFeedback \
    GooglePrintRecommendationService \
    GoogleRestorePrebuilt-v1054408 \
    Jelly \
    KidsSupervisionStub \
    Launcher3 \
    LocationHistoryPrebuilt \
    MarkupGoogle_v2 \
    Messaging \
    MoseyApp \
    Music \
    NexusLauncherRelease \
    OdadPrebuilt \
    Photos \
    PixelThemesStub2026 \
    PixelWallpapers2026 \
    PixelLiveWallpaperPrebuilt-27000055 \
    PrebuiltBugle \
    PrebuiltDeskClockGoogle \
    PrebuiltGoogleAdservicesTvp \
    PrebuiltGoogleTelemetryTvp \
    PulsePrebuilt \
    QuickSearchBox \
    RelationshipsPrebuilt-301 \
    SafetyHubPrebuilt \
    ScribePrebuilt_v8.7.880674799 \
    SetupWizardPixelPrebuilt_cd1a \
    SoundAmplifierPrebuilt_v4.91.886631805 \
    SoundPickerPrebuilt_3.4 \
    SoundRecorder \
    StorageManagerGoogle \
    SwitchAccessPrebuilt_1.17.0.877181440 \
    TagGoogle \
    TurboPrebuilt \
    TurboAdapter \
    VoiceAccessPrebuilt \
    WallpaperAIPrebuilt_10000372 \
    WallpaperEffect \
    WallpaperEmojiPrebuilt-p26-foldable-wallpaper \
    WeatherPixelPrebuilt_10008663 \
    WellbeingPrebuilt \
    YourWidgetsStub \
, $(PRODUCT_PACKAGES))

# AOSP Launcher3 的 QuickStep 实现保留为系统桌面；自研桌面作为可选 HOME。
PRODUCT_PACKAGES += Launcher3QuickStep

# 自研 App，全部来自真机已通过验证的 APK。
PRODUCT_PACKAGES += \
    EvolutionXDialer \
    EvolutionXMms \
    EvolutionXContacts \
    EvolutionXClock \
    EvolutionXCamera \
    EvolutionXGallery \
    EvolutionXBrowser \
    EvolutionXCalculator \
    EvolutionXFileManager \
    EvolutionXCompass \
    EvolutionXIsland \
    EvolutionXRecorder \
    EvolutionXWeather

# 被移除的 NexusLauncherRelease 不能继续留在 dexpreopt 列表里。
PRODUCT_DEXPREOPT_SPEED_APPS := $(filter-out \
    NexusLauncherRelease \
, $(PRODUCT_DEXPREOPT_SPEED_APPS))

# 让系统 Launcher 走 speed 预编译，降低首次进桌面的冷启动抖动。
PRODUCT_DEXPREOPT_SPEED_APPS += Launcher3QuickStep

