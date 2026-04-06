//
//  ProductServices.swift
//  TableView
//
//  Created by Qaim's Macbook  on 06/04/2026.
//

import Foundation

class MyProductService: MyProductProtocol {
    let urlString = "https://dummyjson.com/products"
    func fetchProductData() async throws -> [Product] {
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = try JSONDecoder().decode(Result.self, from: data)
        return decoder.products
    }
}
