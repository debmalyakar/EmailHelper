//
//  File.swift
//  NavigationKit
//
//  Created by debmalyakar on 26/12/26.
//

import Foundation
import SwiftUI

@MainActor
public protocol Coordinator : AnyObject , Observable {
    associatedtype Destination : View
    associatedtype Route : Routable
    
    var navigation : Navigating { get }
    var sheet : Route? { get set }
    var fullScreenCover : Route? { get set }
    
    @ViewBuilder
    func getView(for route: Route) -> Destination
    func present(_ route: Route, as style: PresentationStyle)
    func dismissPresented()
}

public enum PresentationStyle { case sheet, fullScreenCover }

public extension Coordinator {
    func present(_ route: Route, as style: PresentationStyle) {
        switch style {
        case .sheet:           sheet = route
        case .fullScreenCover: fullScreenCover = route
        }
    }
    func dismissPresented() {
        sheet = nil
        fullScreenCover = nil
    }
}

public extension View {
    func destination<C : Coordinator>(viewFor coordinator : C) -> some View {
        modifier(RouteDestination(coordinator: coordinator))
    }
}

struct RouteDestination<C : Coordinator> : ViewModifier {
    @Bindable var coordinator: C
    
    func body(content: Content) -> some View {
        content
            .navigationDestination(for: C.Route.self, destination: {
                coordinator.getView(for: $0)
            })
            .sheet(item: $coordinator.sheet, content: {
                coordinator.getView(for: $0)
            })
    }
}
