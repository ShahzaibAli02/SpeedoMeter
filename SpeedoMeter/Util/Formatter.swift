//
//  Formatter.swift
//  SpeedoMeter
//
//  Created by Shahzaib Ali on 02/08/2025.
//

struct Formatter {
    
    static func formatValue(_ value: Double) -> String {
        if value >= 1000 {
            return String(format: "%.1fk", value / 1000)
        } else {
            return String(format: "%.0f", value)
        }
    }
}
