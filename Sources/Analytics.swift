//
//  TDHTracking.swift
//  TDHTracking
//
//  Created by Thanapon Jindapitak on 8/1/2566 BE.
//

import Foundation

open class TDHAnalytics {
    public static let shared = TDHAnalytics()
    
    private var storageParameters: [String: String] = [:]
    private var isEnabled: Bool = true
    private var providers: [Provider] = []
    
    public func initialize(providers: [Provider]) {
        self.providers = providers
        
        providers.forEach { provider in
            provider.start()
        }
    }
    
    public func isEnabled(_ isEnabled: Bool) {
        self.isEnabled = isEnabled
    }
    
    public func addStorageParameter(params: [String: String]) {
        TDHAnalytics.shared.storageParameters.merge(params)  { (_, new) in new }
    }
    
    public func getStorageParameter(key: String) -> String? {
        return TDHAnalytics.shared.storageParameters[key]
    }
    
    public func setUserID(_ userID: String) {
        if self.isEnabled {
            for provider in self.providers {
                provider.setUserID(userID)
            }
        }
    }
    
    public func logEvent(_ event: AnalyticsEvent, _ targetProviders: [AnalyticsProviderType] = []) {
        if !self.isEnabled {
            return
        }
        
        let eventName = event.name
        let eventValues = event.snakeKeyDictionary(Mirror(reflecting: event))
        
        for provider in self.providers {
            if !targetProviders.isEmpty && !targetProviders.contains(provider.name) {
                continue
            }
            
            switch provider {
            case is AppsFlyerAnalyticsProvider:
                (provider as! AppsFlyerAnalyticsProvider).logEvent(eventName, eventValues)
            case is FirebaseAnalyticsProvider:
                (provider as! FirebaseAnalyticsProvider).logEvent(eventName, eventValues)
            default:
                print("not supported provider: ", provider.name)
            }
        }
    }
}
