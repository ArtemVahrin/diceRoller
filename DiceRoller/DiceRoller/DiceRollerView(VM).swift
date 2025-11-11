//
//  DiceRollerView(VM).swift
//  DiceRoller
//
//  Created by Артём on 14.08.2025.
//

import Foundation

class DiceRollerViewModel: ObservableObject {
    
    static func createDice() -> RollGame.Dice {
        return RollGame.Dice(numberOfSides: 3)
    }
    @Published private var model = createDice()
    
    var numberOfSidesOfDice: Int {
        get {return model.numberOfSides}
        set {model.numberOfSides = newValue}
    }
}
