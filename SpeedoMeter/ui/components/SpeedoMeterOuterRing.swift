//
//  SpeedoMeterOuterRing.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//

import SwiftUI
struct SpeedoMeterOuterRing : View {
        let value : Double
        let backgroundColor : Color
        let progressColor : Color
        init(value: Double, backgroundColor: Color = Colors.paleSilver, progressColor: Color =  Colors.skyBlue) {
            self.value = value
            self.backgroundColor = backgroundColor
            self.progressColor = progressColor
        }
        var body: some View {
            Circle()
                .stroke(backgroundColor, lineWidth: 15)
                .frame(width: 300, height:300)
            
            Circle()
                .trim(from: 0, to: value)
                .stroke(
                    progressColor,
                    style: StrokeStyle(lineWidth:15, lineCap: .round)
                )
                .frame(width: 300, height:300)
                .rotationEffect(.degrees(-210))
        }
    }
