// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

// used to check if On Device AI models is available 
public protocol OnDeviceAIModelAvailability {
    func isOnDeviceModelAvailable() -> Bool
}


// the different kind of AI types that will be handled in the app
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

public enum Tone {
    case formal
    case friendly
    case short
}
