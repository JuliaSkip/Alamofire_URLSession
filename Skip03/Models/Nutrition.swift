//
//  Nutrition.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

struct NutritionAPIResponce: Codable {
    let calories, carbs, fat, protein: Calories?
}

struct Calories: Codable {
    let unit: String
    let value: Int
}

