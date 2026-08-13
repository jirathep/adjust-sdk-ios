//
//  AppFlyerAnalyticsProvider.swift
//  TDHAnalytics
//
//  Created by Thanapon Jindapitak on 11/1/2566 BE.
//

import Foundation
import AppsFlyerLib

public class AppsFlyerAnalyticsProvider: Provider {    
    public var name: AnalyticsProviderType = AnalyticsProviderType.AppFlyer
    public var config: AppsFlyerConfig
    private let instance = AppsFlyerLib.shared()
    
    public init(config: AppsFlyerConfig) {
        instance.appsFlyerDevKey = config.devKey
        instance.appleAppID = config.appleAppID
        instance.isDebug = config.isDebug
        
        self.config = config
    }
    
    public func logEvent(_ name: String, _ values: [String: Any]?) {
        if self.config.isEnabled {
            if self.config.isDebug {
                print("[TDHAnalytics: \(self.name)] log event, name: ", name, ", values: ", JsonString().toJsonString(values: values))
                
                PostToWebRealtimeLogger("[iOS][\(self.name)] name: " + name + ", values: " + JsonString().toJsonString(values: values))
                
                
            }
            
            instance.logEvent(name: name, values: values)
        }
    }
    
    public func setUserID(_ userID: String) {
        if self.config.isEnabled {
            self.instance.customerUserID = userID
        }
    }
    
    public func start() {                
        self.instance.waitForATTUserAuthorization(timeoutInterval: 60)
        self.instance.start()
    }
}
