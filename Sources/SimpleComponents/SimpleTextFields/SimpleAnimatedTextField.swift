//
//  SimpleAnimatedTextField.swift
//  SimpleComponents
//
//  Created by Juan José Menéndez Alarcón on 03/08/25.
//

import SwiftUI

/// Simple animated text field.
///  - Parameters:
///     - label: String parameter used for the label of the text field.
///     - keyboardType: UIKeyboardType parameter used to customize the keyboard presented.
///     Initialized to default by default.
///     - labelColor: Color parameter used to customize the color of the label.
///     - textColor: Color parameter used to customize the color of the text.
///     - dividerColor: Color parameter used to customize the color of the divider.
public struct SimpleAnimatedTextField: View {
    public var label: String
    public var keyboardType: UIKeyboardType
    public var labelColor: Color
    public var textColor: Color
    public var dividerColor: Color
    @State private var text: String = ""
    @FocusState private var isTextFieldSelected: Bool
    @State private var offsetValue: CGFloat = 0
    @State private var fontSize: CGFloat = 15
    public init(label: String,
                keyboardType: UIKeyboardType = .default,
                labelColor: Color,
                textColor: Color,
                dividerColor: Color) {
        self.label = label
        self.keyboardType = keyboardType
        self.labelColor = labelColor
        self.textColor = textColor
        self.dividerColor = dividerColor
    }
    public init(label: String,
                keyboardType: UIKeyboardType = .default,
                mainColor: Color) {
        self.label = label
        self.keyboardType = keyboardType
        self.labelColor = mainColor
        self.textColor = mainColor
        self.dividerColor = mainColor
    }
    public var body: some View {
        ZStack {
            HStack {
                Text(label)
                    .font(.system(size: fontSize))
                    .foregroundStyle(labelColor)
                Spacer()
            } // :HStack
            .offset(y: offsetValue)
            
            VStack {
                    TextField("", text: $text)
                        .focused($isTextFieldSelected)
                        .autocorrectionDisabled()
                        .keyboardType(keyboardType)
                        .textInputAutocapitalization(.never)
                        .foregroundStyle(textColor)
                        .onSubmit {
                            isTextFieldSelected = false
                        }
                
                Divider()
                    .frame(height: 1)
                    .overlay(dividerColor)
            } // :VStack
        } // :ZStack
        .padding()
        .ignoresSafeArea(.keyboard)
        .onTapGesture {
            isTextFieldSelected = false
        }
        .onChange(of: isTextFieldSelected) { newBoolValue in
            if newBoolValue {
                withAnimation(Animation.easeOut) {
                    offsetValue = -25
                    fontSize = 12
                }
            } else if !newBoolValue && text.isEmpty {
                withAnimation(Animation.easeOut) {
                    offsetValue = 0
                    fontSize = 15
                }
            }
        }
    }
}

#Preview {
    SimpleAnimatedTextField(label: "Email",
                            labelColor: .black,
                            textColor: .red,
                            dividerColor: .gray)
    
    SimpleAnimatedTextField(label: "Username",
                            mainColor: .gray)
}
