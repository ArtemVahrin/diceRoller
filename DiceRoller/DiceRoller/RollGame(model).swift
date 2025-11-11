//
//  RollGame(model).swift
//  DiceRoller
//
//  Created by Артём on 14.08.2025.
//

import Foundation


struct RollGame {
    var dice = Dice()
    
    init(numberOfSides: Int ) {
        dice.numberOfSides = numberOfSides
    }
    
    struct Dice {
        var numberOfSides: Int = 6
    }
}

