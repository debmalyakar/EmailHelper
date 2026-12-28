//
//  AppCoordinator.swift
//  EmailHelper
//
//  Created by debmalyakar on 27/12/26.
//

import Foundation
import SwiftUI
import NavigationKit
import ComposeEmailFeature

@MainActor
@Observable
final class AppCoordinator {
    var navigation : Navigator
    var composeEmail : ComposeEmailCoordinator
    
    init() {
        let nav = Navigator(path: NavigationPath())
        self.navigation = nav
        self.composeEmail = ComposeEmailCoordinator(navigation: nav)
    }
}
