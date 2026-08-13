//
//  JsonString.swift
//  TDHAnalytics
//
//  Created by Thanapon Jindapitak on 11/1/2566 BE.
//

import Foundation

public class JsonString {
    private let emptyJson = "{}"
    
    func toJsonString(values: [AnyHashable : Any]?) -> String {
        guard let jsonData = try? JSONSerialization.data(withJSONObject: values!) else { return emptyJson }
        let jsonString = String(bytes: jsonData, encoding: String.Encoding.utf8) ?? emptyJson
        
        return jsonString
    }
}
