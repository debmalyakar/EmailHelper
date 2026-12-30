// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import FoundationModels

public protocol OnDeviceAIModelAvailability {
    func isOnDeviceModelAvailable() -> Bool
}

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

public enum AiType {
    case onDevice
    case cloud
}

public extension AiType {
    func getName() -> String {
        switch self {
        case .onDevice:
            return "On Device"
        case .cloud:
            return "Cloud"
        }
    }
}
