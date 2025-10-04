//
//  RecipeAPIService.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

import Foundation

class RecipeAPIServiceURLSession: RecipeAPIProtocol {
    
    private let apiKeyJ = "e1125124ce06424d92bd601b5864ddc5"
    private let apiKeyJ2 = "e986a43cd6534ccf96594b4b03711713"
    
    func fetchRecipes(for name: String, completion: @escaping ([SpoonacularRecipe]) -> Void) {
        let urlString = "https://api.spoonacular.com/recipes/complexSearch?query=\(name)&number=100&apiKey=\(apiKeyJ)"

        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!) else {
            print("Invalid URL")
            completion([])
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data {
                do {
                    let response = try JSONDecoder().decode(RecipeAPIResponce.self, from: data)
                    DispatchQueue.main.async {
                        completion(response.results)
                    }
                } catch {
                    print("Decoding error: \(error)")
                    DispatchQueue.main.async {
                        completion([])
                    }
                }
            } else {
                print("Request error: \(error?.localizedDescription ?? "Unknown error")")
                DispatchQueue.main.async {
                    completion([])
                }
            }
        }.resume()
    }

    
    func fetchRecipeInformation(for id: Int, completion: @escaping (InformationAPIResponce?) -> Void) {
        let urlString = "https://api.spoonacular.com/recipes/\(id)/information?apiKey=\(apiKeyJ)"

        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!) else {
            print("Invalid URL")
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data {
                do {
                    let instructions = try JSONDecoder().decode(InformationAPIResponce.self, from: data)
                    DispatchQueue.main.async {
                        completion(instructions)
                    }
                } catch {
                    print("Decoding error: \(error)")
                    DispatchQueue.main.async {
                        completion(nil)
                    }
                }
            } else {
                print("Request error: \(error?.localizedDescription ?? "Unknown error")")
                DispatchQueue.main.async {
                    completion(nil)
                }
            }
        }.resume()
    }
    

    func classifyCuisine(title: String, completion: @escaping (CuisineAPIResponse?) -> Void) {
        guard let url = URL(string: "https://api.spoonacular.com/recipes/cuisine?apiKey=\(apiKeyJ)") else {
            completion(nil)
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        var bodyComponents = URLComponents()
        bodyComponents.queryItems = [URLQueryItem(name: "title", value: title)]
        
        request.httpBody = bodyComponents.query?.data(using: .utf8)
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            if let data = data {
                do {
                    let result = try JSONDecoder().decode(CuisineAPIResponse.self, from: data)
                    DispatchQueue.main.async {
                        completion(result)
                    }
                } catch {
                    print("Decoding error: \(error)")
                    DispatchQueue.main.async { completion(nil) }
                }
            } else {
                print("Request error: \(error?.localizedDescription ?? "Unknown error")")
                DispatchQueue.main.async { completion(nil) }
            }
        }.resume()
    }
    
    
    func getNutrition(for title: String, completion: @escaping (NutritionAPIResponce?) -> Void) {
        let urlString = "https://api.spoonacular.com/recipes/guessNutrition?title=\(title)&apiKey=\(apiKeyJ)"

        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!) else {
            print("Invalid URL")
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data {
                do {
                    let instructions = try JSONDecoder().decode(NutritionAPIResponce.self, from: data)
                    DispatchQueue.main.async {
                        completion(instructions)
                    }
                } catch {
                    print("Decoding error: \(error)")
                    DispatchQueue.main.async {
                        completion(nil)
                    }
                }
            } else {
                print("Request error: \(error?.localizedDescription ?? "Unknown error")")
                DispatchQueue.main.async {
                    completion(nil)
                }
            }
        }.resume()
    }

    
}
