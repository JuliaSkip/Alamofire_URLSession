//
//  Recipe.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

import Foundation

struct RecipeAPIResponce: Codable {
    let offset, number: Int
    let results: [SpoonacularRecipe]
    let totalResults: Int
}

struct SpoonacularRecipe: Codable, Identifiable {
    let id: Int
    let title: String
    let image: String
    let imageType: String
}
