    //
    //  RecipeLibraryViewModel.swift
    //  LetEmCook
    //
    //  Created by Michael Spencer on 6/2/26.
    //

    import Foundation
    import Combine

    @MainActor
    final class RecipeLibraryViewModel: ObservableObject {
        @Published var recipes: [ExploreRecipe] = []
        @Published var isLoading = false
        @Published var errorMessage: String?
        @Published var lastUpdated: Date?

        func loadRecipes() async {
            isLoading = true
            defer { isLoading = false }
            do {
                recipes = try await APIService.shared.getRecipesPublicFallback()
                lastUpdated = Date()
                errorMessage = nil
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
