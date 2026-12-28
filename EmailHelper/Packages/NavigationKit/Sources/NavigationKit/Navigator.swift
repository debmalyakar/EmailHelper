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

public extension Routable {
    var id : Self { self }
}

public protocol Navigating : Observable{
    func push(route : any Routable)
    func pop(route : any Routable)
    func popToRoot()
}

@Observable
public final class Navigator : Navigating {
    public var path: NavigationPath

    public init(path: NavigationPath) {
        self.path = path
    }

    public func push(route: any Routable) {
        path.append(route)
    }

    public func pop(route: any Routable) {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    public func popToRoot() {
        path = .init()
    }
}
