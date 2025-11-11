//
//  ContentView.swift
//  DiceRoller
//
//  Created by Артём on 30.04.2025.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject static var viewModel = DiceRollerViewModel()
    var sides: Int = viewModel.numberOfSidesOfDice
    
    @State private var numberOfDice:Int = 1
    var body: some View {
        VStack {
            Text("Dice Roller")
                .font(.largeTitle.lowercaseSmallCaps().bold())
                .foregroundStyle(.white)
            Picker(selection: $sides, content: { //Binding не дает менять значения сторон кубика
                Text("4").tag(4)
                Text("6").tag(6)
                Text("8").tag(8)
                Text("20").tag(20)
            }, label: {
                Text("Number of dice") })
            
            
            
            HStack{
                ForEach(1...numberOfDice, id: \.description) { _ in
                    DiceView(viewModel: DiceRollerViewModel())
                }
            }
            HStack{
                Button("Add Dice",systemImage: "plus.circle.fill") {
                    withAnimation{
                        numberOfDice += 1
                    }
                }
                .disabled(numberOfDice == 5)
                
                Button("Remove Dice",systemImage: "minus.circle.fill") {
                    withAnimation{
                        numberOfDice -= 1
                    }
                }
                .disabled(numberOfDice == 1)
            }
            

            .padding()
            .labelStyle(.iconOnly)
            .font(.title)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.appBlackground)
        .tint(.white)
    }
}

#Preview {
    ContentView()
}
