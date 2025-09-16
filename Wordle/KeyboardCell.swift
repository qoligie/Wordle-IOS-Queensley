//
//  KeyboardCell.swift
//  Wordle
//
//  Created by Mari Batilando on 2/12/23.
//

import UIKit

class KeyboardCell: UICollectionViewCell {

  @IBOutlet weak var label: UILabel!
  @IBOutlet weak var labelContainerView: UIView!
  private var string: String!
  var didSelectString: ((String) -> Void)!

  required init?(coder: NSCoder) {
    super.init(coder: coder)
    let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(didTapString))
    contentView.addGestureRecognizer(tapGestureRecognizer)
  }

  func configure(with string: String) {
    labelContainerView.layer.cornerRadius = 4.0
    labelContainerView.backgroundColor = .gray
 
      // self. is similar to 'this' keyword in Java. Thats how you reference the current instance of the class
      // I stored the string value locally and updated the label text
      self.string = string
      label.text = string
  }

  
  @objc private func didTapString() {
// when tapped, call the closure and pass in the string associated with this cell so that the keyboard controller can know which letter was tapped
        didSelectString(string)

  }
}
