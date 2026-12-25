//
//  Product.swift
//  SwiftUIBasicV1
//
//  Created by Testing on 25/12/26.
//

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let image: String
}
