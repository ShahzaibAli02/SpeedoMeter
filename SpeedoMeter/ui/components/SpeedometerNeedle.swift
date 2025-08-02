//
//  SpeedometerNeedle.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//

import SwiftUI
struct SpeedometerNeedle: View {
    let needleAngle: Double
    var color: Color = Colors.skyBlue

    var body: some View {
        Rectangle()
            .fill(color)
            .frame(width: 5, height: 90)
            .clipShape(Capsule())
            .offset(y: -40)
            .rotationEffect(.degrees(needleAngle))
    }
}
