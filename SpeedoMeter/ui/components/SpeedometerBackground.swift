//
//  SpeedometerBackground.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//


  import SwiftUI
    struct SpeedometerBackground: View {
        var size: CGFloat = 290
        var topColor: Color = Colors.gray
        var bottomColor: Color = Colors.richBlack

        var body: some View {
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [topColor, bottomColor]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: size, height: size)
        }
    }
