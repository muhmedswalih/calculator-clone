//
//  calculatorView.swift
//  calculator
//
//  Created by MUHAMMAD SALIH on 11/03/26.
//

import SwiftUI

struct calculatorView: View {
    
    @EnvironmentObject private var viewModel: ViewModel
    
    var buttonType: [[ButtonType]]{
        [
         [.clear, .allClear, .percent, .operation(.division)],
         [.digit(.seven), .digit(.eight), .digit(.nine), .operation(.multiplication)],
         [.digit(.four), .digit(.five), .digit(.six), .operation(.subtraction)],
         [.digit(.one), .digit(.two), .digit(.three), .operation(.addition)],
         [.negative, .digit(.zero), .decimal, .equals]
        ]
    }

    
    var body: some View {
        VStack{
            
            //spacer
            Spacer()
            
            //text
            displayText
            
            //button pad
            buttonPad
            
        }
        .background(Color.black)

    }
}

// preview

struct CalculatorView_Previews: PreviewProvider {
    static var previews: some View {
        calculatorView()
    }
}

extension calculatorView {
    
    private var displayText: some View {
        Text(viewModel.displayText)
            .padding()
            .foregroundColor(.white)
            .frame(maxWidth: .infinity, alignment: .trailing)
            .font(.system(size: 88, weight: .light))
            .lineLimit(1)
            .minimumScaleFactor(0.2)
    }
    private var buttonPad: some View {
            VStack(spacing: Constants.padding) {
                ForEach(viewModel.buttonTypes, id: \.self) { row in
                    HStack(spacing: Constants.padding) {
                        ForEach(row, id: \.self) { buttonType in
                            CalculatorButton(buttonType: buttonType)
                    }
                }
            }
        }
    }
}
