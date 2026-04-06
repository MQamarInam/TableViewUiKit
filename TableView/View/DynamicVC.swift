//
//  DynamicVC.swift
//  TableView
//
//  Created by Qaim's Macbook  on 03/04/2026.
//

import UIKit

class DynamicVC: UIViewController {
    
    let data: Product
    
    init(data: Product) {
        self.data = data
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private let myImage = CellImage(imageName: "clock")
    
    private let myTitle = CellLabel(
        myfont: .systemFont(ofSize: 22, weight: .semibold),
        color: .black,
        mytext: "Qamar",
        myNumberOfLines: 0,
        clickable: false
    )
    
    private let myDesc = CellLabel(
        myfont: .systemFont(ofSize: 18, weight: .medium),
        color: .gray,
        mytext: "Description",
        myNumberOfLines: 0,
        clickable: false
    )
    
    private let myButton = CellButton(color: .magenta, title: "Go Back")
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        myImage.setImage(from: data.thumbnail ?? "")
        myTitle.text = data.title
        myDesc.text = data.description
        
        configureUI()
    }
    
    func configureUI() {
        view.addSubview(myImage)
        view.addSubview(myTitle)
        view.addSubview(myDesc)
        view.addSubview(myButton)
        
        myButton.addTarget(self, action: #selector(myFunc), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            
            myImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            myImage.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -150),
            myImage.widthAnchor.constraint(equalToConstant: 300),
            myImage.heightAnchor.constraint(equalToConstant: 300),
            
            myTitle.topAnchor.constraint(equalTo: myImage.bottomAnchor, constant: 10),
            myTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            
            myDesc.topAnchor.constraint(equalTo: myTitle.bottomAnchor, constant: 5),
            myDesc.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            myDesc.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 12),
            
            myButton.heightAnchor.constraint(equalToConstant: 40),
            myButton.widthAnchor.constraint(equalToConstant: 120),
            myButton.topAnchor.constraint(equalTo: myDesc.bottomAnchor, constant: 20),
            myButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
            
        ])
    }
    
    @objc func myFunc() {
        navigationController?.popViewController(animated: true)
    }

}

#Preview {
    DynamicVC(data: Product(id: 1, title: "Qamar", description: "iOS Developer", thumbnail: ""))
}
