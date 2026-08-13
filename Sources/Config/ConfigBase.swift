//
//  ConfigBase.swift
//  TDHAnalytics
//
//  Created by Thanapon Jindapitak on 8/2/2566 BE.
//

import Foundation

public class ConfigBase {
    public var isDebug: Bool
    public var isEnabled: Bool
    
    public init(isEnabled: Bool, isDebug: Bool) {
        self.isEnabled = isEnabled
        self.isDebug = isDebug
    }
}
