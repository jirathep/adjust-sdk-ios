//
//  ConsultChannelClick.swift
//  TDHAnalytics
//
//  Created by Thanapon Jindapitak on 11/1/2566 BE.
//

import Foundation

public struct SampleEvent: AnalyticsEvent {
    public var name = "sample_button_clicked"
    
    public init(channel: String, bookingDateTime: String) {
        self.channel = channel
        self.bookingDateTime = bookingDateTime
    }
    
    public let channel: String
    public let bookingDateTime: String
}
