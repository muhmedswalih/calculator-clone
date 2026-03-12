//
//  calculatorApp.swift
//  calculator
//
//  Created by MUHAMMAD SALIH on 11/03/26.
//

import SwiftUI

@main
struct calculatorApp: App {
    var body: some Scene {
        WindowGroup {
            calculatorView()
                .environmentObject(calculatorView.ViewModel())
        }
    }
}
