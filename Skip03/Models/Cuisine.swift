//
//  Cuisine.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

struct CuisineAPIResponse: Codable {
    let cuisine: String
    let cuisines: [String]
    let confidence: Double
}
