//
//  ButtonType.swift
//  calculator
//
//  Created by MUHAMMAD SALIH on 11/03/26.
//
import Foundation
import SwiftUI

enum ButtonType: Hashable, CustomStringConvertible {
    case digit(_ digit: Digit)
    case operation(_ operation: ArithmeticOperation)
    case decimal
    case equals
    case percent
    case allClear
    case clear
    case negative
    
    var description: String{
        switch self{
        case .digit(let digit):
            return digit.description
        case .operation(let operation):
            return operation.description
        case .negative:
            return "+/-"
        case .decimal:
            return "."
        case .equals:
            return "="
        case .percent:
            return "%"
        case .allClear:
            return "AC"
        case .clear:
            return "C"
        }
    }
    
    var backgroundColor: Color {
        switch self {
        case .clear, .allClear, .percent:
            return Color(.lightGray)
        case .operation, .equals:
            return .orange
        case .digit, .decimal, .negative:
            return .secondary
            
        }
    }
    var foregroundColor: Color {
        switch self {
        case .allClear, .clear, .negative, .percent:
            return .white
        default:
            return .white
        }
    }
}
