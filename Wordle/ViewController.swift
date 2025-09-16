//
//  ViewController.swift
//  Wordle
//
//  Created by Mari Batilando on 2/12/23.
//

import UIKit

class ViewController: UIViewController {

  @IBOutlet weak var wordsCollectionView: UICollectionView!
  @IBOutlet weak var keyboardCollectionView: UICollectionView!

  private var boardController: BoardController!
  private var keyboardController: KeyboardController!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupNavigationBar()
        
        boardController = BoardController(collectionView: wordsCollectionView)
        keyboardController = KeyboardController(collectionView: keyboardCollectionView)
    
        keyboardController.didSelectString = { (str_from_keyboard: String) in
            
            // I connected the keyboard to the board:
            // If the tapped key was "DEL", I delete the last character.
            // Otherwise, I enter the letter into the board
            
            if str_from_keyboard == DELETE_KEY {
                self.boardController.deleteLastCharacter()
            } else {
                self.boardController.enter(str_from_keyboard)
            }
        }
  }
}
