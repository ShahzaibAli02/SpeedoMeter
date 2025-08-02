//
//  SpeedoMeterCurrentValue.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//

import SwiftUI
struct SpeedoMeterCurrentValue: View {
    var currentValue: Double

    var body: some View {
        VStack {
            Text(Formatter.formatValue(currentValue))
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(Colors.skyBlue)
                .contentTransition(.numericText())
                .frame(width: 150, height: 100)
                .clipped()
                .frame(width: 290, height: 250, alignment: .bottom)
        }
    }
}
