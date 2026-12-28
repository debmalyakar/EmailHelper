//
//  ToneView.swift
//  FoundationModelExp
//
//  Created by debmalyakar on 20/12/26.
//

import SwiftUI

struct ToneView: View {
    
    var headerText : String
    
    var firstButtonText : String
    var secondButtonText : String
    var thirdButtonText : String
    
    var firstButtonImage : Image
    var secondButtonImage : Image
    var thirdButtonImage : Image
    

    
    var body: some View {
        VStack (alignment: .leading, content: {
            Text(headerText)
                .font(.footnote)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundColor(.secondary)
            HStack {
                ToneButton(isSelected : true, image: firstButtonImage , text: firstButtonText)
                ToneButton(isSelected : true, image: secondButtonImage, text: secondButtonText)
                ToneButton(isSelected : true, image: thirdButtonImage, text: thirdButtonText)
            }
            
            .frame(maxWidth: .infinity)
        })
       
    }
}

#Preview {
    ToneView(headerText: "TONE" , firstButtonText: "Formal" , secondButtonText: "Friendly" , thirdButtonText: "Short" , firstButtonImage : Image(systemName: "face.smiling"), secondButtonImage:Image(systemName: "face.smiling.fill") , thirdButtonImage : Image(systemName: "face.smiling.fill"))
}
