//
//  SimpleAnimatedBorderedTextField.swift
//  SimpleComponents
//
//  Created by Juan José Menéndez Alarcón on 18/10/25.
//

import SwiftUI

public struct SimpleAnimatedBorderedTextField: View {
    public var label: String
    public var keyboardType: UIKeyboardType
    public var labelColor: Color
    public var borderColor: Color
    public var textColor: Color
    @State private var text: String = ""
    @State private var offset: CGFloat = 0
    @FocusState private var isTextFieldSelected: Bool
    public init(label: String,
         keyboardType: UIKeyboardType = .default,
         labelColor: Color,
         borderColor: Color,
         textColor: Color) {
        self.label = label
        self.keyboardType = keyboardType
        self.labelColor = labelColor
        self.borderColor = borderColor
        self.textColor = textColor
    }
    public init(label: String,
         keyboardType: UIKeyboardType = .default,
         mainColor: Color){
        self.label = label
        self.keyboardType = keyboardType
        self.labelColor = mainColor
        self.borderColor = mainColor
        self.textColor = mainColor
    }
    public var body: some View {
        ZStack(alignment: .leading) {
            TextField("", text: $text)
                .foregroundStyle(textColor)
                .focused($isTextFieldSelected)
                .padding()
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(borderColor)
                }

            Text(label)
                .foregroundStyle(labelColor)
                .background(.white)
                .padding()
                .offset(y: offset)
        } // :ZStack
        .padding()
        .onChange(of: isTextFieldSelected) { selectedState in
            if selectedState {
                withAnimation(.bouncy) {
                    offset = -27
                }
            } else if text.isEmpty {
                withAnimation(.bouncy) {
                    offset = 0
                }
            }
        }
    }
}

#Preview {
    SimpleAnimatedBorderedTextField(label: "Usuario",
                                    labelColor: .blue,
                                    borderColor: .blue,
                                    textColor: .black)
}
