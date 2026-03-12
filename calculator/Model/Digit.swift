//
//  buttonTypes.swift
//  calculator
//
//  Created by MUHAMMAD SALIH on 11/03/26.
//

import Foundation

enum Digit: Int, CaseIterable, CustomStringConvertible{
    
    case zero, one, two, three, four, five, six, seven, eight, nine
    
    var description: String{
        "\(rawValue)"
    }

}
