//
//  File.swift
//  ComposeEmailFeature
//
//  Created by debmalyakar on 30/12/26.
//

import Foundation
import SharedDomain

// Use Case (Domain layer)
struct ResolveAgentModelsUseCase {
    let availability: OnDeviceAIModelAvailability

    var understander: AiType { availability.isOnDeviceModelAvailable() ? .onDevice : .cloud }
    var writer: AiType { .cloud }
    var checker: AiType { availability.isOnDeviceModelAvailable() ? .onDevice : .cloud }
    
}

