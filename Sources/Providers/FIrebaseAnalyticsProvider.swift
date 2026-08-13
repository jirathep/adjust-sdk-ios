//
//  FirebaseAnalyticsProvider.swift
//  TDHAnalytics
//
//  Created by Thanapon Jindapitak on 11/1/2566 BE.
//

import Foundation
import FirebaseAnalytics


public class FirebaseAnalyticsProvider: Provider {
    public var name: AnalyticsProviderType = AnalyticsProviderType.Firebase
    public var config: FirebaseConfig
    private let instance : Analytics.Type

    public init(analytics: Analytics.Type, config: FirebaseConfig) {
        instance = analytics
        
        self.config = config
    }

    public func logEvent(_ name: String, _ values: [String : Any]?) {
        if self.config.isEnabled {
            if self.config.isDebug {
                print("[TDHAnalytics: \(self.name)] log event, name: ", name, ", values: ", JsonString().toJsonString(values: values))
                PostToWebRealtimeLogger("[iOS][\(self.name)] log event, name: " + name + ", values: " + JsonString().toJsonString(values: values))
            }
            
            self.instance.logEvent(name, parameters: values)
        }
    }

    public func setUserID(_ userID: String) {
        if self.config.isEnabled {
            self.instance.setUserID(userID)
        }
    }

    public func start() {
        // Firebase Analytics already started, no need to do anything here
    }
}
