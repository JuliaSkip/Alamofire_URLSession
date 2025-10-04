//
//  APIProtocol.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

protocol RecipeAPIProtocol {
    func fetchRecipes(for name: String, completion: @escaping ([SpoonacularRecipe]) -> Void)
    func fetchRecipeInformation(for id: Int, completion: @escaping (InformationAPIResponce?) -> Void)
    func classifyCuisine(title: String, completion: @escaping (CuisineAPIResponse?) -> Void)
    func getNutrition(for title: String, completion: @escaping (NutritionAPIResponce?) -> Void)
}
