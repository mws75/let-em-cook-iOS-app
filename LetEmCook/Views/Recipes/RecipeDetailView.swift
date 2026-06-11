//
//  RecipeDetailView.swift
//  LetEmCook
//
//  Created by Michael Spencer on 6/10/26.
//

import SwiftUI

struct RecipeDetailView: View {
    let recipe: ExploreRecipe
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24){
                header
                nutritionPills
                timeRow
                ingredientsSection
                instructionsSection
            }
            .padding()
        }
        .navigationTitle(recipe.name)
        .navigationBarTitleDisplayMode(.inline)
    }
    private var header: some View {
        HStack(spacing: 16){
            Text(recipe.emoji).font(.system(size: 64))
            VStack(alignment: .leading, spacing: 4){
                Text(recipe.name).font(.title2).fontWeight(.bold)
                Text(recipe.category.capitalizedFirst).fontWeight(.bold)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("by \(recipe.creatorName)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
    }
    
    private var nutritionPills: some View {
        VStack(alignment: .leading, spacing: 8){
            Text("Per serving").font(.caption).foregroundStyle(.secondary)
            HStack(spacing: 8){
                Pill(label: "cal", value: recipe.nutrition.caloriesDisplay, color: .orange)
                Pill(label: "protein", value: recipe.nutrition.proteinDisplay, color: .blue)
                Pill(label: "fat", value: recipe.nutrition.fatDisplay, color: .yellow)
                Pill(label: "carbs", value: recipe.nutrition.carbDisplay, color: .green)
                Pill(label: "sugart", value: recipe.nutrition.sugarDisplay, color: .pink)
            }
        }
    }
    
    private var timeRow: some View {
        HStack(spacing: 16){
            Label("Active \(recipe.time.activeTimeDisplay)", systemImage: "timer")
            Label("Total \(recipe.time.totalTimeDisplay)", systemImage: "clock")
        }
        .font(.caption)
        .foregroundStyle(.secondary)
    }
    
    private var ingredientsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Ingredients")
                .font(.title3)
                .fontWeight(.semibold)

            let bySection = Dictionary(grouping: recipe.ingredientsJson) {
                $0.section
            }

            ForEach(bySection.keys.sorted(), id: \.self) { section in
                VStack(alignment: .leading, spacing: 4) {
                    Text(section.capitalized)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    ForEach(bySection[section] ?? []) { ingredient in
                        Text("• \(ingredient.displayText)")
                    }
                }
            }
        }
    }
    
    private var instructionsSection: some View {
        VStack (alignment: .leading, spacing: 12){
            Text("Instrucitons").font(.title).fontWeight(.semibold)
            ForEach(recipe.instructionsJson) {step in
                HStack(alignment: .top, spacing:12){
                    Text("\(step.step).")
                        .fontWeight(.semibold)
                        .foregroundStyle(.orange)
                        .frame(width: 24, alignment: .trailing)
                    Text(step.text)
                }
            }
        }
    }
}


private struct Pill: View {
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 2){
            Text(value).font(.caption).fontWeight(.bold)
            Text(label).font(.system(size:9)).foregroundStyle(.secondary)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .background(color.opacity(0.15))
        .cornerRadius(8)
    }
}
