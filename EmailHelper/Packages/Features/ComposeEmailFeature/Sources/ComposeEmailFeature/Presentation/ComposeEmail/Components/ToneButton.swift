//
//  ToneButton.swift
//  FoundationModelExp
//
//  Created by debmalyakar on 19/12/26.
//

import SwiftUI

struct ToneButton: View {
    var isSelected : Bool = false
    
    var image : Image
    var text : String
    
    var onSelection : (() -> Void)
    
    var selectedColor = Color.white
    var unSelectedTextColor = Color.black
    var unSelectedImageColor = Color.indigo
    
    var selectedBackgroundColor = Color.indigo
    var unSelectedBackgroundColor = Color.white
    
    var body: some View {
        
        Button(action : {
            onSelection()
        } , label : {
            VStack(alignment : .center , spacing: 0) {
                image
                    .frame(width: 20, height: 20)
                    .foregroundColor(isSelected ? selectedColor : unSelectedImageColor)
                    .padding(EdgeInsets(top: 8, leading: 0, bottom: 0, trailing: 0))
                Text(text)
                    .foregroundColor(isSelected ? selectedColor : unSelectedTextColor)
                    .font(.subheadline)
                    .padding(EdgeInsets(top: 0, leading: 0, bottom: 8, trailing: 0))
            }
            .frame(maxWidth: .infinity)
            .background(content: {
              isSelected ? selectedBackgroundColor : unSelectedBackgroundColor
            })
            .cornerRadius(10)
        })

    }
}

#Preview {
    ToneButton(isSelected : true, image: Image(systemName: "face.smiling"), text: "Friendly", onSelection: {})
}
#Preview {
    ToneButton(isSelected : false, image: Image(systemName: "heart.fill"), text: "Friendly", onSelection: {})
}
