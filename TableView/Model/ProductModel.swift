//
//  ProductModel.swift
//  TableView
//
//  Created by Qaim's Macbook  on 06/04/2026.
//

import Foundation

struct Result: Codable {
    let products: [Product]
}

struct Product: Codable {
    let id: Int?
    let title: String?
    let description: String?
    let thumbnail: String?
}
