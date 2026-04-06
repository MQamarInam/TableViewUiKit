//
//  ProductProtocol.swift
//  TableView
//
//  Created by Qaim's Macbook  on 06/04/2026.
//

import Foundation

protocol MyProductProtocol {
    func fetchProductData() async throws -> [Product]
}
