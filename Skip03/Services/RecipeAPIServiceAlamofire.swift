//
//  RecipeAPIServiceAlamofire.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

import Foundation
import Alamofire

class RecipeAPIServiceAlamofire: RecipeAPIProtocol {
    
    private let apiKeyJ = "e1125124ce06424d92bd601b5864ddc5"
    private let apiKeyJ2 = "e986a43cd6534ccf96594b4b03711713"
    
    
    func fetchRecipes(for name: String, completion: @escaping ([SpoonacularRecipe]) -> Void) {
        let url = "https://api.spoonacular.com/recipes/complexSearch?query=\(name)&number=100&apiKey=\(apiKeyJ)"
        
        AF.request(url)
            .validate()
            .responseDecodable(of: RecipeAPIResponce.self) { response in
                switch response.result {
                case .success(let data):
                    completion(data.results)
                case .failure(let error):
                    print("Recipes request error: \(error)")
                    completion([])
                }
            }
    }
    
    func fetchRecipeInformation(for id: Int, completion: @escaping (InformationAPIResponce?) -> Void) {
        let url = "https://api.spoonacular.com/recipes/\(id)/information?apiKey=\(apiKeyJ)"
        
        AF.request(url)
            .validate()
            .responseDecodable(of: InformationAPIResponce.self) { response in
                switch response.result {
                case .success(let data):
                    completion(data)
                case .failure(let error):
                    print("Information request error: \(error)")
                    completion(nil)
                }
            }
    }
    
    func classifyCuisine(title: String, completion: @escaping (CuisineAPIResponse?) -> Void) {
        let url = "https://api.spoonacular.com/recipes/cuisine?apiKey=\(apiKeyJ)"
        
        AF.request(
            url,
            method: .post,
            parameters: ["title": title],
            encoder: URLEncodedFormParameterEncoder.default
        )
        .validate()
        .responseDecodable(of: CuisineAPIResponse.self) { response in
            switch response.result {
            case .success(let data):
                completion(data)
            case .failure(let error):
                print("Cuisine request error: \(error)")
                completion(nil)
            }
        }
    }

    
    func getNutrition(for title: String, completion: @escaping (NutritionAPIResponce?) -> Void) {
        let url = "https://api.spoonacular.com/recipes/guessNutrition?title=\(title)&apiKey=\(apiKeyJ)"
        
        AF.request(url)
            .validate()
            .responseDecodable(of: NutritionAPIResponce.self) { response in
                switch response.result {
                case .success(let data):
                    completion(data)
                case .failure(let error):
                    print("Nutrition request error: \(error)")
                    completion(nil)
                }
            }
    }
    
    
}

