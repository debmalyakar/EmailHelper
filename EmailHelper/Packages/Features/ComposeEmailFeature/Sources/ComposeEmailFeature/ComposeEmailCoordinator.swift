//
//  File.swift
//  ComposeEmailFeature
//
//  Created by debmalyakar on 27/12/26.
//

import Foundation
import NavigationKit
import SwiftUI
import AIKit

public enum ComposeEmailRoute : Routable {
    case composeEmail
}

@MainActor
@Observable
public final class ComposeEmailCoordinator : Coordinator {

    public var navigation : Navigating

    public init(navigation: Navigating, sheet: ComposeEmailRoute? = nil, fullScreenCover: ComposeEmailRoute? = nil) {
        self.navigation = navigation
        self.sheet = sheet
        self.fullScreenCover = fullScreenCover
    }
    public var sheet : ComposeEmailRoute?
    public var fullScreenCover : ComposeEmailRoute?
    
    @ViewBuilder
    public func getView(for route: ComposeEmailRoute) -> some View {
        switch route {
        case .composeEmail:
            let onDeviceModelAvailability = OnDeviceAIModelAvailabilityImpl()
            let resolveModelUseCase = ResolveAgentModelsUseCase(availability: onDeviceModelAvailability)
            let vm = ComposeEmailViewModel(resolveAgentsModelUseCase: resolveModelUseCase)
            ComposeEmailView(viewModel: vm)
        }
    }
}

