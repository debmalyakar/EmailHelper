//
//  HelperDisplayView.swift
//  FoundationModelExp
//
//  Created by debmalyakar on 20/12/26.
//

import SwiftUI
import DesignSystem

struct HelperDisplayView: View {
    
    var title : String
    var subTitle : String
    var imageName: String
    var color: Color
    
    var body: some View {
        VStack(alignment:.center) {
            RoundImage(imageName: imageName, color: color)
            Text(title)
                .font(.body)
            Text(subTitle)
                .font(.subheadline)
                .foregroundStyle(Color.secondary)
        }
        
    }
}

#Preview {

    HelperDisplayView(title: "Understander", subTitle: "On-Device", imageName: "text.magnifyingglass", color: Color.blue)
}
