//
//  CellButton.swift
//  TableView
//
//  Created by Qaim's Macbook  on 06/04/2026.
//

import UIKit

class CellButton: UIButton {
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    init(color: UIColor, title: String) {
        super.init(frame: .zero)
        self.backgroundColor = color
        setTitle(title, for: .normal)
        configureUI()
    }
    
    func configureUI() {
        titleLabel?.font = .systemFont(ofSize: 22, weight: .semibold)
        layer.cornerRadius = 10
        translatesAutoresizingMaskIntoConstraints = false
    }
    
}
