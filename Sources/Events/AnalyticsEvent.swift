//
//  AnalyticsEvent.swift
//  TDHAnalytics
//
//  Created by Thanapon Jindapitak on 11/1/2566 BE.
//

import Foundation

public protocol AnalyticsEvent {
    var name: String { get }
}
extension AnalyticsEvent {
    func snakeKeyDictionary(_ mirror: Mirror) -> [String: Any] {
        var dictionary = [String: Any]()
        for (key, value) in mirror.children {
            if let key = key {
                if key != "name" {
                    let snakeKey = key.camelCaseToSnakeCase()
                    dictionary[snakeKey] = value
                }
            }
        }
        return dictionary
    }
    public var typeName: String {
        return String(describing: Self.self)
    }
}
