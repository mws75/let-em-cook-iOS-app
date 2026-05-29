//
//  NutritionInfo.swift
//  LetEmCook
//
//  Created by Michael Spencer on 5/14/26.
//
import Foundation

struct NutritionInfo: Codable, Hashable {
    let calories: Double
    let proteinG: Double
    let fatG: Double
    let carbG: Double
    let sugarG: Double
    
    static let zero = NutritionInfo(calories: 0, proteinG : 0, fatG: 0, carbG: 0, sugarG: 0)
    
    static func + (lhs: NutritionInfo, rhs: NutritionInfo) -> NutritionInfo{
        NutritionInfo(
            calories: lhs.calories + rhs.calories,
            proteinG: lhs.proteinG + rhs.proteinG,
            fatG:     lhs.fatG     + rhs.fatG,
            carbG:    lhs.carbG    + rhs.carbG,
            sugarG:   lhs.sugarG   + rhs.sugarG
            
        )
    }
    var caloriesDisplay: String {"\(Int(calories))"}
    var proteinDisplay: String {"\(Int(proteinG))g"}
    var fatDisplay: String {"\(Int(fatG))g"}
    var carbDisplay: String {"\(Int(carbG))g"}
    var sugarDisplay: String {"\(Int(sugarG))g"}
    
    func percentageOf(dailyCaloricGoal: Double ) -> Double{
        return 100 * (self.calories / dailyCaloricGoal)
    }
}
