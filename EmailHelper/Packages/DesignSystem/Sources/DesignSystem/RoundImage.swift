//
//  RoundImage.swift
//  FoundationModelExp
//
//  Created by debmalyakar on 20/12/26.
//

import SwiftUI

public struct RoundImage: View {

    var imageName: String
    var color: Color

    public init(imageName: String, color: Color) {
        self.imageName = imageName
        self.color = color
    }

    public var body: some View {
        Image(systemName: imageName)
            .padding(15)
            .foregroundStyle(color)
            .background(content: {
                color.opacity(0.2)
            })
            .clipShape(Circle())
    }
}

#Preview {
    RoundImage(imageName: "text.magnifyingglass", color: Color.blue)
    RoundImage(imageName: "pencil.line", color: Color.purple)
    RoundImage(imageName: "checkmark.seal", color: Color.green)
}
