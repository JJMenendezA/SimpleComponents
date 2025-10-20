//
//  SimpleAnimatedSecureTextField.swift
//  SimpleComponents
//
//  Created by Juan José Menéndez Alarcón on 16/10/25.
//

import SwiftUI
/// Simple animated secure text field.
///  - Parameters:
///     - label: String parameter used for the label of the secure text field.
///     - keyboardType: UIKeyboardType parameter used to customize the keyboard presented.
///     Initialized to default by default.
///     - labelColor: Color parameter used to customize the color of the label.
///     - textColor: Color parameter used to customize the color of the text.
///     - dividerColor: Color parameter used to customize the color of the divider.
public struct SimpleAnimatedSecureTextField: View {
    public var label: String
    public var keyboardType: UIKeyboardType
    public var labelColor: Color
    public var textColor: Color
    public var dividerColor: Color
    @State private var isShowingText: Bool = false
    @State private var text: String = ""
    @FocusState private var isTextFieldSelected: Bool
    @State private var offsetValue: CGFloat = 0
    @State private var fontSize: CGFloat = 15
    @State private var iconOffsetValue: CGFloat = 10
    public init(label: String,
         keyboardType: UIKeyboardType = .default,
         mainColor: Color) {
        self.label = label
        self.labelColor = mainColor
        self.textColor = mainColor
        self.dividerColor = mainColor
        self.keyboardType = keyboardType
    }
    public init(label: String,
                keyboardType: UIKeyboardType = .default,
                labelColor: Color,
                textColor: Color,
                dividerColor: Color) {
        self.label = label
        self.labelColor = labelColor
        self.textColor = textColor
        self.dividerColor = dividerColor
        self.keyboardType = keyboardType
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
                if isShowingText {
                    TextField("", text: $text)
                        .focused($isTextFieldSelected)
                        .autocorrectionDisabled()
                        .keyboardType(keyboardType)
                        .textInputAutocapitalization(.never)
                        .foregroundStyle(textColor)
                        .onSubmit {
                            isTextFieldSelected = false
                        }
                        .overlay {
                            if !text.isEmpty {
                                HStack {
                                    Spacer()
                                    Button(action: { isShowingText = false },
                                           label: {
                                        Image(systemName: "eye.fill")
                                            .resizable()
                                            .frame(width: 25, height: 16)
                                    })
                                    .foregroundStyle(labelColor)
                                } // :HStack
                            }
                        }
                } else {
                    SecureField("", text: $text)
                        .focused($isTextFieldSelected)
                        .autocorrectionDisabled()
                        .keyboardType(keyboardType)
                        .textInputAutocapitalization(.never)
                        .foregroundStyle(textColor)
                        .onSubmit {
                            isTextFieldSelected = false
                        }
                        .overlay {
                            if !text.isEmpty {
                                HStack {
                                    Spacer()
                                    Button(action: { isShowingText = true },
                                           label: {
                                        Image(systemName: "eye.slash.fill")
                                            .resizable()
                                            .frame(width: 25, height: 16)
                                    })
                                    .foregroundStyle(labelColor)
                                } // :HStack
                                .offset(y: iconOffsetValue)
                            }
                        }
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
        .onChange(of: text) { newTextValue in
            if !newTextValue.isEmpty {
                withAnimation(Animation.bouncy) {
                    iconOffsetValue = 0
                }
            } else {
                isShowingText = false
                withAnimation(Animation.bouncy) {
                    iconOffsetValue = 10
                }
            }
        }
    }
}

#Preview {
    SimpleAnimatedSecureTextField(label: "Password",
                                  mainColor: .black)
}
