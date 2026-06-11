//
//  Category.swift
//  LetEmCook
//
//  Created by Michael Spencer on 5/19/26.
//

import SwiftUI

struct RecipeCategory: Codable, Identifiable, Hashable, Sendable {
    let categoryId: Int
    let userId: Int
    let categoryName: String
    let colorHex: String
    
    var id: Int {categoryId}
    var color: Color {Color(hex: colorHex) ?? .gray}
    
    enum CodingKeys: String, CodingKey {
        case categoryId = "category_id"
        case userId = "user_id"
        case categoryName = "category_name"
        case colorHex = "color_hex"
    }
}

enum DefaultCategory: String, CaseIterable{
    case breakfast, lunch, dinner, snack, dessert
    case chicken, beef, fish, pork, seafood
    case soup, pasta, salad
    case vegetarian, vegan
    
    var displayName: String {rawValue.capitalizedFirst}
    				
    var colorHex: String {
        switch self {
        case .breakfast: return "#F59E0B"
        case .lunch: return "#10B981"
        case .dinner: return "#6366F1"
        case .snack: return "#EC4899"
        case .dessert: return "#F472B6"
        case .chicken: return "#F97316"
        case .beef: return "#DC2626"
        case .pork: return "#FB923C"
        case .fish: return "#06B6D4"
        case .seafood: return "#0891B2"
        case .soup: return "#EAB308"
        case .pasta: return "#D97706"
        case .salad: return "#22C55E"
        case .vegetarian: return "#4ADE80"
        case .vegan: return "#16A34A"
        }
        
    }
}
