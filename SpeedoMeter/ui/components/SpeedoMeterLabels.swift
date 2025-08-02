//
//  SpeedoMeterLabels.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//

import SwiftUI
struct SpeedoMeterLabels : View {
        let labels : [Double]
        let labelTexts : [String]
        let startAngle : Double
        var body: some View {
            ForEach(0..<labels.count, id: \.self) { index in
                let angle = Double(index) * (startAngle / Double(labels.count - 1)) - 210 // 240 degree arc starting from -210
                let radians = angle * .pi / 180
                let radius: Double = 115
                let x = cos(radians) * radius
                let y = sin(radians) * radius
                
                Text(labelTexts[index])
                    .foregroundColor(.white)
                    .font(.system(size: 15, weight: .bold))
                    .offset(x: x, y: y)
            }
        }
    }
