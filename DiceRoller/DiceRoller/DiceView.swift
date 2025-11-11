//
//  DiceView.swift
//  DiceRoller
//
//  Created by Артём on 30.04.2025.
//

import SwiftUI

struct DiceView: View {
    @ObservedObject var viewModel: DiceRollerViewModel
    
    @State private var numberOfPips: Int = 1
    
    var body: some View {
        VStack{
            Image(systemName: "die.face.\(numberOfPips)")
                .resizable()
                .frame(maxWidth: 100, maxHeight: 100)
                .aspectRatio(1, contentMode: .fit)
                .foregroundStyle(.black, .white)
            
            Button("Roll") {
                withAnimation{
                    numberOfPips = Int.random(in: 1...viewModel.numberOfSidesOfDice)
                }
            }
            .buttonStyle(.bordered)
        }
    }
}
#Preview {
    DiceView(viewModel: DiceRollerViewModel())
}
