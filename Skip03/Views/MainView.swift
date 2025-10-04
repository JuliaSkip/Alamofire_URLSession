//
//  MainView.swift
//  Skip03
//
//  Created by Скіп Юлія Ярославівна on 22.09.2025.
//

import SwiftUI

struct MainView: View {
    
    @State private var fetchedRecipes: [SpoonacularRecipe] = []
    private let recipeAPI = RecipeAPIServiceAlamofire()
    //private let recipeAPI = RecipeAPIServiceURLSession()
    @State private var searchText: String = ""
    @FocusState private var isTextFieldFocused: Bool
    @State private var showAlert = false
    @State var nutritionInfo: String = ""
    
    
    var body: some View {
        NavigationStack {
            VStack {
                
                makeRecipesList(for: fetchedRecipes)
                
                Spacer()
                
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitle("FoodSearch")
            .onAppear {
                fetchRecipes()
            }
            .onTapGesture {
                isTextFieldFocused = false
            }
            
        }
    }
    
    @ViewBuilder
    func makeHomePage() -> some View {
        makeRecipesList(for: fetchedRecipes)
    }
    
    
    
    @ViewBuilder
    func makeRecipesList(for recipes: [SpoonacularRecipe]) -> some View {
        VStack{
            
            HStack{
                TextField("Search by title...", text: $searchText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal, 5)
                    .focused($isTextFieldFocused)
                    .overlay(
                        HStack {
                            Spacer()
                            if !searchText.isEmpty {
                                Button(action: {
                                    searchText = ""
                                }) {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(.gray)
                                }
                                .padding(.trailing, 10)
                            }
                        }
                    )
                
                Button(action: {
                    fetchRecipes()
                }) {
                    Text("Search Recipes")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(5)
                        .padding(.horizontal, 10)
                        .background(Color(red: 94/255, green: 170/255, blue: 104/255))
                        .cornerRadius(12)
                        .shadow(radius: 4)
                }
                .padding(.horizontal)
                
            }
            
            ScrollView {
                ForEach(recipes) { recipe in
                    NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
                        VStack {
                            
                            HStack{
                                AsyncImage(url: URL(string: recipe.image)) { phase in
                                    if let image = phase.image {
                                        image
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 120, height: 120)
                                            .clipped()
                                            .cornerRadius(12)
                                            .padding(.trailing, -10)
                                            .padding(10)
                                    } else if phase.error != nil {
                                        Text("Failed to load image")
                                            .padding(.horizontal)
                                    } else {
                                        ProgressView()
                                            .padding()
                                    }
                                }
                                
                                VStack(alignment: .center) {
                                    
                                    Spacer()
                                    
                                    Text(recipe.title)
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.black)
                                    
                                    Spacer()
                                    
                                    Button(action: {
                                        getNutrition(recipe.title)
                                    }) {
                                        Text("Nutrition")
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .padding(5)
                                            .padding(.horizontal, 10)
                                            .background(Color(red: 94/255, green: 170/255, blue: 104/255))
                                            .cornerRadius(12)
                                            .shadow(radius: 4)
                                    }.alert(isPresented: $showAlert) {
                                        Alert(
                                            title: Text("Nutrition Info"),
                                            message: Text(nutritionInfo),
                                            dismissButton: .default(Text("OK"))
                                        )
                                    }
                                    
                                }
                                .background(.white)
                                .frame(maxWidth: 200)
                                .padding(10)
                                
                            }
                        }
                        .background(Color.white)
                        .cornerRadius(15)
                        .shadow(radius: 4)
                        .padding(.horizontal)
                        .padding(.vertical, 6)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
        }
    }
    
    func getNutrition(_ title: String) {
        recipeAPI.getNutrition(for: title) { nutrition in
            DispatchQueue.main.async {
                self.nutritionInfo = """
                Calories: \(nutrition?.calories?.value ?? 0) \(nutrition?.calories?.unit ?? "calories")
                Carbs: \(nutrition?.carbs?.value ?? 0) \(nutrition?.carbs?.unit ?? "g")
                Protein: \(nutrition?.protein?.value ?? 0) \(nutrition?.protein?.unit ?? "g")
                Fat: \(nutrition?.fat?.value ?? 0) \(nutrition?.fat?.unit ?? "g")
                """
                self.showAlert = true
            }
        }
    }
    
    private func fetchRecipes() {
        recipeAPI.fetchRecipes(for: searchText) { recipes in
            DispatchQueue.main.async {
                self.fetchedRecipes = recipes
            }
        }
    }
}



#Preview {
    MainView()
}
