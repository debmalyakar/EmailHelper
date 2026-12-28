//
//  RootView.swift
//  EmailHelper
//
//  Created by debmalyakar on 27/12/26.
//

import Foundation
import SwiftUI
import NavigationKit
import ComposeEmailFeature

struct RootView : View {
    
    let app : AppCoordinator
    
    var body : some View {
        @Bindable var navigator = app.navigation
        NavigationStack(path: $navigator.path) {
            app.composeEmail.getView(for: .composeEmail)
                .destination(viewFor: app.composeEmail)
        }
    }
}
