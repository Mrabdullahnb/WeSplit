//
//  ContentView.swift
//  WeatherEverywhere
//
//  Created by Abdullah Butt on 15/04/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople  = 2
    @State private var tipPercentage = 20
    @FocusState private var amountIsFocused: Bool
    
    let tipPercentages = [10, 15, 20, 25, 0]
    var totalPerPerson:Double {
        let peopleCount = Double(numberOfPeople + 2)
        let tipSelection = Double(tipPercentage)
        let tipValue = checkAmount/100 * tipSelection
        let grandTotal = checkAmount + tipValue
        let amountPerPerson = grandTotal / peopleCount
        return amountPerPerson
    }
    var grandTotal:Double {
        let tipValue = checkAmount / 100 * Double(tipPercentage)
        return tipValue + checkAmount
    }
   
    var body: some View {
        NavigationStack{
            
            Form {
                Section{
                    TextField ("Amount", value: $checkAmount, format: .currency(code : Locale.current.currency?.identifier ?? "USD"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    Picker ("Number of People", selection: $numberOfPeople){
                        ForEach(2..<100) {
                            Text("\($0) People")
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
                Section("How Much do you Want to tip?"){
                    
                    Picker("Tip Percentage", selection: $tipPercentage){
                        ForEach (0..<101){
                            Text("\($0)%")
                        }
                    }
                    .pickerStyle(.wheel)
                }
                Section ("Amount Per Person"){
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
                Section("Total Check Amount "){
                    Text(grandTotal, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
            }
            .navigationTitle("WeSplit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if amountIsFocused {
                    Button("Done"){
                        amountIsFocused = false
                    }
                    
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
