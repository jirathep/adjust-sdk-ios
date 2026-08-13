//
//  AnalyticsProvider.swift
//  TDHAnalytics
//
//  Created by Thanapon Jindapitak on 11/1/2566 BE.
//

import Foundation

public protocol Provider {
    var name: AnalyticsProviderType { get }
    
    func start()
    func logEvent(_ name: String, _ values: [String : Any]?)
    func setUserID(_ userID: String)
}


public enum AnalyticsProviderType {
    case AppFlyer, Firebase
}


// TODO: remove after UAT
extension Provider {
    func PostToWebRealtimeLogger (_ message: String) {
        // Prepare URL
        let url = URL(string: "http://13.228.73.205:7071")
        guard let requestUrl = url else { fatalError() }
        
        // Prepare URL Request Object
        var request = URLRequest(url: requestUrl)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type") // change as per server requirements
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        
        let parameters: [String: Any] = [
            "message": message
        ]
        
        do {
            // convert parameters to Data and assign dictionary to httpBody of request
            request.httpBody = try JSONSerialization.data(withJSONObject: parameters)
          } catch let error {
            print(error.localizedDescription)
            return
          }
        
        // Perform HTTP Request
        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
                
                // Check for Error
                if let error = error {
                    print("Error took place \(error)")
                    return
                }
        }
        task.resume()
    }
}
