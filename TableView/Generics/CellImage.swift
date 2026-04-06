//
//  ToDo.swift
//  TableView
//
//  Created by Qaim's Macbook  on 06/04/2026.
//

import UIKit

class CellImage: UIImageView {
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    init(imageName: String) {
        super.init(frame: .zero)
        self.image = UIImage(systemName: imageName)
        configureUI()
    }
    
    func configureUI() {
        
        layer.cornerRadius = 10
        contentMode = .scaleAspectFit
        clipsToBounds = true
        tintColor = .gray
        translatesAutoresizingMaskIntoConstraints = false

    }
    
}
