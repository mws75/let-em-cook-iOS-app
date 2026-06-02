//
//  RecipeLibraryView.swift
//  LetEmCook
//
//  Created by Michael Spencer on 6/2/26.
//
import SwiftUI

struct RecipeLibraryView: View {
    @StateObject private var viewModel = RecipeLibraryViewModel()
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("My Recipes")
                .refreshable { await viewModel.loadRecipes()}
                .task { await viewModel.loadRecipes()}
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading && viewModel.recipes.isEmpty {
            ProgressView("Loading recipes...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else if let error = viewModel.errorMessage, viewModel.recipes.isEmpty {
            VStack(spacing: 12) {
                Image(systemName: "exclamationmark.triangle")
                    .font(.largeTitle)
                Text(error).multilineTextAlignment(.center)
                Button("Retry") {Task {await viewModel.loadRecipes()}}
                    .buttonStyle(.borderedProminent)
            }
            .padding()
        } else if viewModel.recipes.isEmpty {
            ContentUnavailableView("No recipes yet", systemImage: "book")
        } else {
            List(viewModel.recipes) { recipe in
                RecipeCardView (
                    emoji: recipe.emoji,
                    name: recipe.name,
                    category: recipe.category,
                    nutrition: recipe.nutrition
                )
            }
            .listStyle(.plain)
        }
    }
}

#Preview {
    RecipeLibraryView()
}
