//
//  SpeedometerCenterDot.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//


 import SwiftUI
    struct SpeedometerCenterDot: View {
        var color: Color = Colors.richBlack
        var size: CGFloat = 60

        var body: some View {
            Circle()
                .fill(color)
                .frame(width: size, height: size)
                .shadow(radius: 2)
        }
    }
    
