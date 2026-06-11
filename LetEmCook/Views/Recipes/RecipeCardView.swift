//
//  RecipeCardView.swift
//  LetEmCook
//
//  Created by Michael Spencer on 6/2/26.
//
import SwiftUI

struct RecipeCardView: View {
    let emoji: String
    let name: String
    let category: String
    let nutrition: NutritionInfo
    let colorHex: String
    
    var body: some View {
        HStack(spacing: 12) {
            Circle().fill(Color(hex: colorHex) ?? .gray)
                .frame(width: 30, height: 30)
            
            VStack(alignment: .leading, spacing: 4){
                Text(name).font(.headline).lineLimit(1)
                
                Text(category.capitalizedFirst)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                HStack(spacing: 8){
                    Label(nutrition.caloriesDisplay, systemImage: "flame")
                    Label(nutrition.proteinDisplay, systemImage: "figure.strengthtraining.traditional")
                }
                Spacer()
            }
            .padding(.vertical, 6)
        }
    }
}

#Preview {
    RecipeCardView(
        emoji: "🍗",
        name: "Chicken Tikka Masala",
        category: "dinner",
        nutrition: NutritionInfo(calories: 420, proteinG: 35, fatG: 18, carbG: 22, sugarG: 6),
        colorHex: "#6366F1"
    )
    .padding()
}
