//
//  EmailHelperApp.swift
//  EmailHelper
//
//  Created by debmalyakar on 26/12/26.
//

import SwiftUI

@main
struct EmailHelperApp: App {
    let appCoordinator : AppCoordinator = AppCoordinator()
    var body: some Scene {
        WindowGroup {
            RootView(app: appCoordinator)
        }
    }
}
