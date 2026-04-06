//
//  TableVC.swift
//  TableView
//
//  Created by Qaim's Macbook  on 03/04/2026.
//

import UIKit

class TableVC: UIViewController {
    
    let myProductViewModel: MyProductViewModel = MyProductViewModel()
    
    private let myTable: UITableView = {
        let myTable = UITableView()
        myTable.rowHeight = UITableView.automaticDimension
        myTable.allowsSelection = true
        myTable.register(MyTableCell.self, forCellReuseIdentifier: MyTableCell.identifier)
        myTable.translatesAutoresizingMaskIntoConstraints = false
        return myTable
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Products"
        navigationController?.navigationBar.prefersLargeTitles = true
        view.backgroundColor = .systemBackground
        myTable.dataSource = self
        myTable.delegate = self

        configureUI()
        
        Task {
            await myProductViewModel.fetchProductData()
            DispatchQueue.main.async {
                self.myTable.reloadData()
            }
        }
    }
    
    func configureUI() {
        view.addSubview(myTable)
        
        NSLayoutConstraint.activate([
            
            myTable.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor),
            myTable.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            myTable.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            myTable.bottomAnchor.constraint(equalTo: view .bottomAnchor),
            
        ])
    }

}

#Preview {
    TableVC()
}

extension TableVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        myProductViewModel.myDataArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = myTable.dequeueReusableCell(withIdentifier: MyTableCell.identifier, for: indexPath) as? MyTableCell else {
            fatalError("Error while dequeue the custom cell...")
        }
        let item = myProductViewModel.myDataArray[indexPath.row]
        cell.setupCell (
            title: item.title ?? "no title",
            desc: item.description ?? "N Description",
            imageUrl: item.thumbnail ?? ""
        )
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleDescriptionTap(_:)))
        cell.myDesc.addGestureRecognizer(tapGesture)
        
        cell.accessoryType = .disclosureIndicator
        return cell
    }
    
    @objc func handleDescriptionTap(_ sender: UITapGestureRecognizer) {
        if let label = sender.view as? UILabel {
            label.numberOfLines = (label.numberOfLines == 0) ? 2 : 0
            myTable.beginUpdates()
            myTable.endUpdates()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        navigationController?.pushViewController(DynamicVC(data: myProductViewModel.myDataArray[indexPath.row]), animated: true)
        myTable.deselectRow(at: indexPath, animated: true)
    }
    
}
