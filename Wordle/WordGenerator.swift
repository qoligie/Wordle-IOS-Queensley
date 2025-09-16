//
//  WordGenerator.swift
//  Wordle
//
//  Created by Mari Batilando on 2/20/23.
//

import Foundation

class WordGenerator {
  // Exercise 8: Add more possible words and return a **random** string every time `generateRandomWord` is called
  // IMPORTANT: MAKE SURE ALL THE LETTERS IN THE NEW WORDS YOU ADD ARE CAPITALIZED (e.g. "AUDIO" instead of "audio")
  // Tip: Look at the Array API documentation to see what method returns a random element
  // Checkpoint: After finishing this exercise, you should now have a different goal word each time you run the app! Try printing out the selected goal word to check. If it's not working, check that you have done this exercise correctly.
  static let possibleWords = ["AUDIO", "BRAVE", "CRANE", "DREAM", "FRAME", "GLARE", "HUMOR", "INPUT", "JUMBO", "CLOUD", "PLANT", "SHINE", "TRUCK", "VIVID", "WORLD", "YOUTH", "ZEBRA","QUICK", "FROST", "GHOST", "LIGHT", "MIGHT", "NIGHT", "OCEAN", "PRIDE", "QUEEN", "RIVER", "STONE", "THINK", "UNITY", "VALUE", "WATER", "CRANE", "BLADE", "DRIVE", "TRACK", "SMILE", "BAKED", "CATCH", "FAITH", "GRACE", "HEART", "IDEAL", "JAZZY", "KNACK", "LEMON", "MAGIC", "NOBLE", "OPERA", "PEACH", "QUILT", "ROAST", "SWEET", "TIGER", "USUAL", "VOUCH", "WORTH", "YIELD", "ZESTY", "BLINK", "CHAMP", "DUSKY", "EAGER", "FANCY", "GRAZE", "HAPPY", "IVORY", "JOLLY", "KARMA", "LUSHY", "MERRY", "FIFTY", "ORBIT", "PUNCH", "QUIRK", "RALLY", "SLICK", "TANGO", "UNITE", "VIVID", "WALTZ"]
  static func generateRandomWord() -> String? {
  // returning a random word from the list.
    return possibleWords.randomElement()
 
  }
}

