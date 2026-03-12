//
//  Calculator.swift
//  calculator
//
//  Created by MUHAMMAD SALIH on 11/03/26.
//
import Foundation

struct Calculator{
    
    private struct ArithmeticExpression: Equatable {
        var number: Decimal
        var operation: ArithmeticOperation
        
        mutating func evaluate(with SecondNumber: Decimal) -> Decimal{
            switch operation {
            case .addition:
                return number + SecondNumber
            case .subtraction:
                return number - SecondNumber
            case .multiplication:
                return number * SecondNumber
            case .division:
                if SecondNumber == 0{
                    return .nan
                }
                return number / SecondNumber
            }
            
        }
        
    }
    
    //properties
    private var newNumber: Decimal?{
        didSet{
            carryingNegative = false
            carryingDecimal = false
            carryingZeroCount = 0
            if newNumber != nil {
                pressedClear = false
            }
        }
    }
     
    private var expression: ArithmeticExpression?
    private var result: Decimal?
    private var carryingNegative: Bool = false
    private var carryingDecimal: Bool = false
    private var carryingZeroCount: Int = 0
    private var pressedClear: Bool = false



    
    //Computed Properties
    var displayText: String{
        if let result = number, result.isNaN{
            return "Not Applicable"
        }
        return getNumberString(forNumber: number, withCommas: true)
    }
    
    var showAllClear: Bool {
        newNumber == nil && expression == nil && result == nil || pressedClear
    }
    
    var number: Decimal? {
        if pressedClear || carryingDecimal {
            return newNumber
        }
        return newNumber ?? expression?.number ?? result
    }
    
    private var containsDecimal: Bool {
        return getNumberString(forNumber: number).contains(".")
    }
    

    //Operations
    mutating func setDigit(_ digit: Digit) {
        if containsDecimal && digit == .zero {
            carryingZeroCount += 1
            return
        }
        let numberString = getNumberString(forNumber: newNumber)
        if numberString == "0" && digit != .zero && !carryingDecimal {
            newNumber = Decimal(digit.rawValue)
        } else {
            newNumber = Decimal(string: numberString + "\(digit.rawValue)")
        }
    }
    
    mutating func setOperations(_ operation: ArithmeticOperation){
        guard var number = newNumber ?? result else { return }

        if var existingExpression = expression {
            number = existingExpression.evaluate(with: number)
        }

        expression = ArithmeticExpression(number: number, operation: operation)

        // Start next number with 0
        newNumber = 0
    }
    
    mutating func clear() {
        guard let number = newNumber else {return}
        var numberString = getNumberString(forNumber: number)
        
        numberString.removeLast()
        
        if numberString.isEmpty{
            newNumber = nil
        }
        else{
            newNumber = Decimal(string: numberString)
        }

    }
    mutating func allClear(){
        newNumber = nil
        expression = nil
        result = nil
        carryingNegative = false
        carryingDecimal = false
        carryingZeroCount = 0
        
    }
    mutating func setPercent(){
        if let number = newNumber {
            newNumber = number / 100
            return
        }
        if let number = result {
            result = number / 100
            return
        }
        
    }
    
    mutating func evaluate(){
        guard let number = newNumber, var expressionToEvaluate = expression else {return}
        result = expressionToEvaluate.evaluate(with: number)
        expression = nil
        newNumber = nil
        
    }

    mutating func toggleSign(){
        if let number = newNumber {
            newNumber = -number
            return
        }
        if let number = result {
            result = -number
            return
        }
        carryingNegative.toggle()
        
    }
    mutating func setDecimal() {
        if containsDecimal { return }

        if newNumber == nil {
            newNumber = 0
        }

        carryingDecimal = true
    }
    
    //helper functions
    
    private func getNumberString(forNumber number: Decimal?, withCommas: Bool = false) -> String {
        var numberString = (withCommas ? number?.formatted(.number) : number.map(String.init)) ?? "0"
        
        if carryingNegative {
            numberString.insert("-", at: numberString.startIndex)
        }
        
        if carryingDecimal {
            numberString.insert(".", at: numberString.endIndex)
        }
        
        // Add this
        if carryingZeroCount > 0 {
            numberString.append(String(repeating: "0", count: carryingZeroCount))
        }
        
        return numberString
    }
    
    private func canAddDigit(_ digit: Digit) -> Bool{
        return number != nil || digit != .zero
    }
}
