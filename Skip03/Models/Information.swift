//
//  Information.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

import Foundation

struct InformationAPIResponce: Codable {
    let id: Int
    let title: String
    let image: String
    let imageType: String
    let servings, readyInMinutes, cookingMinutes, preparationMinutes: Int?
    let license, sourceName: String?
    let sourceURL: String?
    let spoonacularSourceURL: String?
    let healthScore, spoonacularScore: Double?
    let pricePerServing: Double?
    let cheap: Bool?
    let dairyFree: Bool?
    let gaps: String?
    let glutenFree: Bool?
    let instructions: String?
    let ketogenic, lowFodmap: Bool?
    let sustainable, vegan, vegetarian, veryHealthy: Bool?
    let dishTypes: [String]?
    let extendedIngredients: [ExtendedIngredient]?
    let summary: String?
}

struct ExtendedIngredient: Codable {
    let aisle: String?
    let amount: Double?
    let consistency: Consistency
    let id: Int?
    let image: String?
    let measures: Measures?
    let meta: [String]?
    let name, original, originalName, unit: String?
}

enum Consistency: String, Codable {
    case liquid = "LIQUID"
    case solid = "SOLID"
}

struct Measures: Codable {
    let metric, us: Metric
}

struct Metric: Codable {
    let amount: Double
    let unitLong, unitShort: String
}

