//
//  CalculatorButtonStyle.swift
//  calculator
//
//  Created by MUHAMMAD SALIH on 11/03/26.
//

import SwiftUI

struct CalculatorButtonStyle: ButtonStyle {
    var size: CGFloat
    var foregroundColor: Color
    var backgroundColor: Color
    
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 32, weight: .medium))
            .frame(width: size, height: size)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .overlay{
                if configuration.isPressed{
                    Color(white: 1.0, opacity: 0.2)
                }
            }
            .clipShape(Capsule())
        
    }
}
