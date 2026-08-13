//
//  AppsFlyerConfig.swift
//  TDHAnalytics
//
//  Created by Thanapon Jindapitak on 15/3/2566 BE.
//

import Foundation


public class AppsFlyerConfig: ConfigBase {
    public var devKey: String
    public var appleAppID: String
    
    public init(devKey: String, appleAppID: String, isEnabled: Bool, isDebug: Bool) {
        self.devKey = devKey
        self.appleAppID = appleAppID
        
        super.init(isEnabled: isEnabled, isDebug: isDebug)
    }
}
