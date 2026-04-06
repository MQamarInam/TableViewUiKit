//
//  ProductRepository.swift
//  TableView
//
//  Created by Qaim's Macbook  on 06/04/2026.
//

import Foundation

class MyRepository: MyProductProtocol {
    let myProductService: MyProductService
    init(myProductService: MyProductService = MyProductService()) {
        self.myProductService = myProductService
    }
    func fetchProductData() async throws -> [Product] {
        try await myProductService.fetchProductData()
    }
}
