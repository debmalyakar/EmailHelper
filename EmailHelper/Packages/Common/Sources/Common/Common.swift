// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public enum Tone {
    case formal
    case friendly
    case short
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
