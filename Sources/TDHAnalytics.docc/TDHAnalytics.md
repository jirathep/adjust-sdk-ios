# ``TDHAnalytics``

TDHAnalytics is designed for iOS app to track custom event, sending to analytics provider


## Usage

```
// using providers and start
let appsFlyer = AppsFlyerAnalyticsProvider(devKey: "aaaaaa", appleAppID: "bbbbbbb", isEnable: false, isDebug: true)

let firebase = FirebaseAnalyticsProvider(analytics: Analytics, isEnable: true, isDebug: true)

let config = Config(providers: [appsFlyer, firebase], isEnable: true, isDebug: false)

TDHAnalytics.shared.initialize(config)

```

### log event
`TDHAnalytics.shared.logEvent(ConsultChannelClick(channel: "video", bookingDatetime: "1234568789"))`
`TDHAnalytics.shared.logEvent(BannerClick(bannerId: "test"))`


### storage parameter
```
TDHAnalytics.shared.addStorageParameter(params: ["key": "value"])
TDHAnalytics.shared.getStorageParameter("key")
```

---
## Build as xcframework
```
# archive platform iOS-Simulator
xcodebuild archive -project TDHAnalytics.xcodeproj -scheme TDHAnalytics -destination "generic/platform=iOS Simulator" -archivePath "archives/TDHAnalytics-iOS_Simulator" SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES


# archive platform iOS
xcodebuild archive -project TDHAnalytics.xcodeproj -scheme TDHAnalytics -destination "generic/platform=iOS" -archivePath "archives/TDHAnalytics-iOS" SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES

# create xcframework

xcodebuild -create-xcframework \
    -archive archives/TDHAnalytics-iOS_Simulator.xcarchive -framework TDHAnalyticsSDK.framework \     
    -archive archives/TDHAnalytics-iOS.xcarchive -framework TDHAnalyticsSDK.framework \
    -output xcframeworks/TDHAnalyticsSDK.xcframework
```


