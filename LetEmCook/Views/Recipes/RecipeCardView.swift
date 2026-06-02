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
    
    var body: some View {
        HStack(spacing: 12) {
            Text(emoji).font(.system(size: 40))
            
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
