//
//  myTableCell.swift
//  TableView
//
//  Created by Qaim's Macbook  on 03/04/2026.
//

import UIKit

class MyTableCell: UITableViewCell {
    
    static let identifier = "myIdentifier"
    
    private let myImage = CellImage(imageName: "clock")
    private let myTitle = CellLabel(
        myfont: .systemFont(ofSize: 18, weight: .semibold),
        color: .black,
        mytext: "Title",
        myNumberOfLines: 0,
        clickable: false
    )
    let myDesc = CellLabel(
        myfont: .systemFont(ofSize: 16, weight: .medium),
        color: .gray,
        mytext: "Description",
        myNumberOfLines: 2,
        clickable: true
    )
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func setupCell(title: String, desc: String, imageUrl: String) {
        myImage.setImage(from: imageUrl)
        myImage.image =  UIImage(named: "clock")
        myTitle.text = title
        myDesc.text = desc
    }
    
    func configureUI() {
        
        contentView.addSubview(myImage)
        contentView.addSubview(myTitle)
        contentView.addSubview(myDesc)
        
        NSLayoutConstraint.activate([
            
            myImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            myImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 4),
            myImage.widthAnchor.constraint(equalToConstant: 80),
            myImage.heightAnchor.constraint(equalToConstant: 80),
            
            myTitle.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 7),
            myTitle.bottomAnchor.constraint(equalTo: myDesc.topAnchor),
            myTitle.leadingAnchor.constraint(equalTo: myImage.trailingAnchor, constant: 12),
            myTitle.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
            myDesc.topAnchor.constraint(equalTo: myTitle.bottomAnchor),
            myDesc.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -7),
            myDesc.leadingAnchor.constraint(equalTo: myImage.trailingAnchor, constant: 12),
            myDesc.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
        ])
        
    }

}

#Preview {
    TableVC()
}
