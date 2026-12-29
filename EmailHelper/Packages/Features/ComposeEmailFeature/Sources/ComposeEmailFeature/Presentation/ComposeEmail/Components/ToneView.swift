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
    
    var isFirstButtonSelected : Bool
    var isSecondButtonSelected : Bool
    var isThirdButtonSelected : Bool
    
    var firstButtonCallback : (() -> ())
    var secondButtonCallback : (() -> ())
    var thirdButtonCallback : (() -> ())


    
    var body: some View {
        VStack (alignment: .leading, content: {
            Text(headerText)
                .font(.footnote)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundColor(.secondary)
            HStack {
                ToneButton(isSelected : isFirstButtonSelected, image: firstButtonImage , text: firstButtonText , onSelection: firstButtonCallback)
                ToneButton(isSelected : isSecondButtonSelected, image: secondButtonImage, text: secondButtonText , onSelection: secondButtonCallback)
                ToneButton(isSelected : isThirdButtonSelected, image: thirdButtonImage, text: thirdButtonText , onSelection: thirdButtonCallback)
            }
            
            .frame(maxWidth: .infinity)
        })
       
    }
}

#Preview {
    ToneView(headerText: "TONE" , firstButtonText: "Formal" , secondButtonText: "Friendly" , thirdButtonText: "Short" , firstButtonImage : Image(systemName: "face.smiling"), secondButtonImage:Image(systemName: "face.smiling.fill") , thirdButtonImage : Image(systemName: "face.smiling.fill"),
             isFirstButtonSelected: false , isSecondButtonSelected: false , isThirdButtonSelected: false,
             firstButtonCallback: {} ,
             secondButtonCallback: {},
             thirdButtonCallback: {})
}
