//
//  SpeedometerView.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//

import SwiftUI

struct SpeedometerView: View {
    @State private var currentValue: Double = 0
    @State private var inputValue: String = ""
    @State private var animatedValue: Double = 0
    @State private var animatedProgress: Double = 0
    
    let labels : [Double] = [0, 1000, 5000, 10000, 25000, 50000, 100000]
    let labelTexts = ["0", "1k", "5k", "10k", "25k", "50k", "100k+"]
    
    let startAngle : Double = 240
    
    var body: some View {
        VStack(spacing: 40) {
            // Speedometer
            ZStack {
                
                SpeedoMeterOuterRing(value: animatedValue)
                
                // Inner dark circle
                SpeedometerBackground()
                
                
                // Labels around the circle
                SpeedoMeterLabels(
                    labels: labels,
                    labelTexts: labelTexts,
                    startAngle: startAngle
                )
                
                // Center value display
                SpeedoMeterCurrentValue(currentValue: currentValue)
                
                
                // Center dot
                SpeedometerCenterDot()
                
                
                // Needle
                SpeedometerNeedle(needleAngle: needleAngle )
                
                
                
            }
           
            InputSection(inputValue: $inputValue) {
                updateSpeedometer()
            }
            
        }
        .padding()
    }
    
    
    



   
  
    /**
     ========================================================================================
     **
     **                                                                             Helper Methods
     **
     =======================================================================================
     **/

    
    func normalizeProgressValue(for number: Double, with labels: [Double]) -> Double {
        guard let min = labels.first, let max = labels.last, number >= min else { return 0.0 }
        if number >= max { return 1.0 }
        
        for i in 0..<labels.count - 1 {
            let lower = labels[i]
            let upper = labels[i + 1]
            if number <= upper {
                let stepFraction = 1.0 / Double(labels.count - 1)
                let inSegmentProgress = (number - lower) / (upper - lower)
                return Double(i) * stepFraction + inSegmentProgress * stepFraction
            }
        }
        return 1.0
    }
   
    
    /**
     =============================================  updateSpeedometer()  ===========================================
     **/
    
    private func updateSpeedometer() {
        guard let value = Double(inputValue) else {
            return
        }
      
        withAnimation(.bouncy(duration: 3)) {
            currentValue = value
            animatedProgress = normalizeProgressValue(for: value, with: labels)
            animatedValue = animatedProgress * 6 / 9
            
        }
    }
    
   
    private var needleAngle: Double {
        return animatedProgress * startAngle + startAngle
    }
    
}
