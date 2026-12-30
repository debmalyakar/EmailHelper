// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import FoundationModels
import SharedDomain

// checks availability of onDevice model
public struct OnDeviceAIModelAvailabilityImpl: OnDeviceAIModelAvailability {
    
    public init() {}
    
   public func isOnDeviceModelAvailable() -> Bool {
        if #available(iOS 26.0, *) {
            return  SystemLanguageModel.default.availability == .available
        }
        return false
    }
}

