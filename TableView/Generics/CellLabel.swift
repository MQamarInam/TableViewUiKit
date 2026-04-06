//
//  CellLabel.swift
//  TableView
//
//  Created by Qaim's Macbook  on 06/04/2026.
//

import UIKit

class CellLabel: UILabel {
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    init(myfont: UIFont, color: UIColor, mytext: String, myNumberOfLines: Int, clickable: Bool) {
        super.init(frame: .zero)
        font = myfont
        textColor = color
        numberOfLines = myNumberOfLines
        text = mytext
        isUserInteractionEnabled = clickable
        configureUI()
    }
    
    func configureUI() {
        textAlignment = .left
        lineBreakMode = .byWordWrapping
        translatesAutoresizingMaskIntoConstraints = false
    }
    
}
