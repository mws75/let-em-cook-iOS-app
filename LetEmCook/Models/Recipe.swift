//
//  Recipe.swift
//  LetEmCook
//
//  Created by Michael Spencer on 5/14/26.
//
import Foundation

struct Recipe: Codable, Identifiable, Hashable {
    let recipeId: Int
    let userId: Int
    let userName: String
    let isPublic: Int
    let isCreatedByUser: Int
    let category: String
    let name: String
    let servings: Int
    let perServingCalories: Double
    let perServingProteinG: Double
    let perServingFatG: Double
    let perServingCarbsG: Double
    let perServingSurgarG: Double
    let ingredientsJson: [Ingredient]
    let instructionsJson: [Instruction]
    let emoji: String
    let tags: [String]
    let time: CookTime
    
    var id: Int {recipeId}
    
    var nutrition: NutritionInfo {
        NutritionInfo(
            calories: perServingCalories,
            proteinG: perServingProteinG,
            fatG: perServingFatG,
            carbG: perServingCarbsG,
            sugarG: perServingSurgarG
        )
    }
    
    var servingDisplay: String {
        var servingsText = ""
        if self.servings != 1 {
            servingsText = "\(self.servings) servings"
        } else {
            servingsText = "1 serving"
        }
        return servingsText
        
    }
    
    enum CodingKeys: String, CodingKey{
        case recipeId = "recipe_id"
        case userId = "user_id"
        case userName = "user_name"
        case isPublic = "is_public"
        case isCreatedByUser = "is_created_by_user"
        case category, name, servings
        case perServingCalories = "per_serving_calories"
        case perServingProteinG = "per_serving_protein_g"
        case perServingFatG =  "per_serving_fat_g"
        case perServingCarbsG = "per_serving_carbs_g"
        case perServingSurgarG = "per_serving_sugar_g"
        case ingredientsJson = "ingredients_json"
        case instructionsJson = "instructions_json"
        case emoji, tags, time
    }
    
    static func == (lhs: Recipe, rhs: Recipe) -> Bool {
        lhs.recipeId == rhs.recipeId
    }
    
    func hash(into hasher: inout Hasher){
        hasher.combine(recipeId)
    }
}

struct Ingredient: Codable, Identifiable, Hashable {
    let name: String
    let quantity: Double
    let unit: String?
    let prep: String?
    let optional: Bool?
    let section: String
    
    
    var id: String {"\(section)-\(name)-\(quantity)\(unit ?? "")"}
    
    var displayText: String {
        var parts: [String] = []
        
        if quantity > 0 {
            if let unit, !unit.isEmpty {
                parts.append("\(formatQuantity(quantity)) \(unit)")
            } else {
                parts.append(formatQuantity(quantity))
            }
        }
        
        parts.append(name)
        
        if let prep, !prep.isEmpty {
            parts.append("(\(prep))")
        }
        
        if optional ?? false {
            parts.append("(optional)")
        }
        
        return parts.joined(separator: " ")
    }
    
    private func formatQuantity(_ q: Double) -> String {
        if q == Double(Int(q)) {return "\(Int(q))"}
        let fractions: [(Double, String)] = [
            (0.25, "1/4"), (0.33, "1/3"), (0.5, "1/2"), (0.67, "2/3"), (0.75, "3/4")
        ]
        let whole = Int(q)
        let frac = q - Double(whole)
        for (val, str) in fractions {
            if abs(frac - val) < 0.05 {
                return whole > 0 ? "\(whole) \(str)" : str
            }
        }
        return String(format: "%.1f", q)
    }
}

struct Instruction: Codable, Identifiable, Hashable {
    let step: Int
    let text: String
    var id: Int { step }
}

struct CookTime: Codable, Hashable {
    let activeMin: Int
    let totalTime: Int
    enum CodingKeys: String, CodingKey {
        case activeMin = "active_min"
        case totalTime = "total_time"
    }
    
    var activeTimeDisplay: String {formatMinutes(activeMin)}
    var totalTimeDisplay: String {formatMinutes(totalTime)}
    
    private func formatMinutes(_ mins: Int) -> String {
        if mins < 60 {return "\(mins) min"}
        let h = mins / 60
        let m = mins % 60
        return m > 0 ? "\(h)h \(m)m" : "\(h)h"
    }
}

// Explore Recipe - Slightly Different than Recipe Struct
struct ExploreRecipe: Codable, Identifiable, Hashable {
    let recipeId: Int
    let userId: Int
    let userName: String
    let isPublic: Int
    let isCreatedByUser: Int
    let category: String
    let name: String
    let servings: Int
    let perServingCalories: Double
    let perServingProteinG: Double
    let perServingFatG: Double
    let perServingCarbsG: Double
    let perServingSugarG: Double
    let ingredientsJson: [Ingredient]
    let instructionsJson: [Instruction]
    let emoji: String
    let tags: [String]
    let time: CookTime
    let creatorName: String
    let creatorProfilePic: String?
    let clickCount: Int
    let addCount: Int
    
    var id: Int {recipeId}
    
    var nutrition: NutritionInfo {
        NutritionInfo(calories: perServingCalories,
                      proteinG: perServingProteinG,
                      fatG: perServingFatG,
                      carbG: perServingCarbsG,
                      sugarG: perServingSugarG
        )
    }
    
    enum CodingKeys: String, CodingKey {
        case recipeId = "recipe_id"
        case userId = "user_id"
        case userName = "user_name"
        case isPublic = "is_public"
        case isCreatedByUser = "is_created_by_user"
        case category, name, servings
        case perServingCalories = "per_serving_calories"
        case perServingProteinG = "per_serving_protein_g"
        case perServingFatG = "per_serving_fat_g"
        case perServingCarbsG = "per_serving_carbs_g"
        case perServingSugarG = "per_serving_sugar_g"
        case ingredientsJson = "ingredients_json"
        case instructionsJson = "instructions_json"
        case emoji, tags, time
        case creatorName = "creator_name"
        case creatorProfilePic = "creator_profile_pic"
        case clickCount = "click_count"
        case addCount = "add_count"
    }
    
    static func == (lhs: ExploreRecipe, rhs: ExploreRecipe) -> Bool {
        lhs.recipeId == rhs.recipeId
    }
    
    func hash(into hasher: inout Hasher){
        hasher.combine(recipeId)
    }
}
