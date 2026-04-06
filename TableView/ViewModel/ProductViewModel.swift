//
//  ProductViewModel.swift
//  TableView
//
//  Created by Qaim's Macbook  on 06/04/2026.
//

import Foundation

class MyProductViewModel {
    var myDataArray: [Product] = []
    let myRepository: MyProductProtocol
    init(myRepository: MyProductProtocol = MyRepository()) {
        self.myRepository = myRepository
    }
    
    func fetchProductData() async {
        do {
            let data = try await myRepository.fetchProductData()
            myDataArray = data
        } catch {
            print("Error \(error)")
        }
    }
}
