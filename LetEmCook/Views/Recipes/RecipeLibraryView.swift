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
                .navigationTitle("")
                .toolbar{
                    ToolbarItem(placement: .principal){
                        VStack(spacing: 2){
                            Text("My Recipes")
                                .font(.headline)
                            Text(lastUpdatedLabel)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .refreshable { await viewModel.loadRecipes() }
                .task {
                    if viewModel.recipes.isEmpty {
                        await viewModel.loadRecipes()
                    }
                }
        }
    }
    
    private var lastUpdatedLabel: String {
        guard let date = viewModel.lastUpdated else { return "Not yet loaded" }
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full  // "2 minutes ago" vs "2 min. ago"
        return "Updated \(formatter.localizedString(for: date, relativeTo: Date()))"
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
                NavigationLink{
                    RecipeDetailView(recipe: recipe)} label: {
                        
                        RecipeCardView (
                            emoji: recipe.emoji,
                            name: recipe.name,
                            category: recipe.category,
                            nutrition: recipe.nutrition,
                            colorHex: DefaultCategory(rawValue: recipe.category.lowercased())?.colorHex ?? "#8E8E93"
                        )
                    }
                    .listStyle(.plain)
            }
        }
    }
}

#Preview {
    RecipeLibraryView()
}
