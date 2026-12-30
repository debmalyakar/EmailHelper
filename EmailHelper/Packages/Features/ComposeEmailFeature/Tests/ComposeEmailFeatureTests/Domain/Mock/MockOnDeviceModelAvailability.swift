//
//  File.swift
//  ComposeEmailFeature
//
//  Created by debmalyakar on 30/12/26.
//

import Foundation
@testable import ComposeEmailFeature
@testable import SharedDomain

final class MockOnDeviceModelAvailability : OnDeviceAIModelAvailability {
    var onDeviceModelAvailability: Bool
    
    init(onDeviceModelAvailability: Bool) {
        self.onDeviceModelAvailability = onDeviceModelAvailability
    }
    
    func isOnDeviceModelAvailable() -> Bool {
        onDeviceModelAvailability
    }
}

extension MockOnDeviceModelAvailability {
    static func getModelAsAvailable() -> MockOnDeviceModelAvailability {
        MockOnDeviceModelAvailability(onDeviceModelAvailability: true)
    }
    
    static func getModelAsNotAvailable() -> MockOnDeviceModelAvailability {
        MockOnDeviceModelAvailability(onDeviceModelAvailability: false)
    }
}
