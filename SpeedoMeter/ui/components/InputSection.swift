//
//  InputSection.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//

import SwiftUI
struct InputSection: View {
    @Binding var inputValue: String
    var updateAction: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter value (0-100k)", text: $inputValue)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.numberPad)
                .lineLimit(1)
                .frame(maxWidth: 200)

            Button("Update Speedometer") {
                updateAction()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(Colors.skyBlue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
    }
}
