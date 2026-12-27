//
//  File.swift
//  NavigationKit
//
//  Created by debmalyakar on 26/12/26.
//

import Foundation
import SwiftUI
import Observation


public protocol Routable : Hashable , Identifiable {}

extension Routable {
    var id : Self { self }
}

public protocol Navigating {
    func push(route : any Routable)
    func pop(route : any Routable)
    func popToRoot()
}

final class Navigator : Navigating {
    var path: NavigationPath
    
    init(path: NavigationPath) {
        self.path = path
    }
    
    func push(route: any Routable) {
        path.append(route)
    }
    
    func pop(route : any Routable) {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    func popToRoot() {
        path = .init()
    }
}
