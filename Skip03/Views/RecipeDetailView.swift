//
//  RecipeDetailView.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

import SwiftUI

struct RecipeDetailView: View {
    var recipe: SpoonacularRecipe
    @State var info: InformationAPIResponce?
    @State var cuisine: CuisineAPIResponse?
    private let recipeAPI = RecipeAPIServiceAlamofire()
    //private let recipeAPI = RecipeAPIServiceURLSession()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(recipe.title)
                    .font(.largeTitle)
                    .bold()
                    .padding(.top)

                AsyncImage(url: URL(string: recipe.image)) { phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(height: 250)
                            .clipped()
                            .cornerRadius(12)
                    } else if phase.error != nil {
                        Text("Failed to load image")
                    } else {
                        ProgressView()
                    }
                }
                .padding(.bottom)

                Spacer()
                
                if let cuisine = cuisine {
                    Text("This is \(cuisine.cuisines[0]) cuisine with \(Int(cuisine.confidence * 100))% confidence")
                        .font(.title2)
                        .bold()
                        .padding(.top)
                }
                
                if let servings = info?.servings {
                    Text("Servings: \(servings)")
                        .font(.title2)
                        .bold()
                        .padding(.top)
                }
                
                if let readyInMinutes = info?.readyInMinutes {
                    Text("Ready in minutes: \(readyInMinutes)")
                        .font(.title2)
                        .bold()
                        .padding(.top)
                }
                
                if let healthScore = info?.healthScore {
                    Text("HealthScore: \(healthScore)")
                        .font(.title2)
                        .bold()
                        .padding(.top)
                }
                
                if let instructions = info?.instructions {
                    Text("Instructions: \(instructions)")
                        .font(.title2)
                        .bold()
                        .padding(.top)
                }
                
            }
            .padding(.horizontal)
        }
        .onAppear {
            recipeAPI.fetchRecipeInformation(for: recipe.id) { res in
                DispatchQueue.main.async {
                    if let info = res {
                        self.info = info
                    }
                }
            }
            
            recipeAPI.classifyCuisine(title: recipe.title) { response in
                DispatchQueue.main.async {
                    if let cuisine = response {
                        self.cuisine = cuisine
                    }
                }
            }
            

        }
        .navigationTitle("Recipe Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
