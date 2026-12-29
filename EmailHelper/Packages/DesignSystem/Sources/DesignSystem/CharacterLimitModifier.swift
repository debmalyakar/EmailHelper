//
//  File.swift
//  DesignSystem
//
//  Created by debmalyakar on 28/12/26.
//

import Foundation
import SwiftUI

public struct CharacterLimitModifier : ViewModifier {
    
    var limit : Int
    @Binding var text : String
    
    public func body(content: Content) -> some View {
        content
            .onChange(of: text) { _ , newValue in
                if newValue.count > limit {
                    text = String(newValue.prefix(limit))
                }
            }
    }
}

public extension View {
    func limitTextField(text : Binding<String> , limit : Int) -> some View{
       modifier(CharacterLimitModifier(limit: limit, text: text))
    }
}
