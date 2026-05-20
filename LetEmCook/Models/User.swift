//
//  User.swift
//  LetEmCook
//
//  Created by Michael Spencer on 5/19/26.
//

import Foundation

struct User: Codable, Identifiable {
    let userId: Int
    let userName: String
    let email: String
    let profilePicUrl: String
    let planTier: String
    let isDeleted: Int
    let role: String
    let stripeCustomerId: String?
    let stripeSubscriptionId: String?
    
    var id: Int { userId }
    var isPro: Bool { planTier == "pro" }
    
    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case userName = "user_name"
        case email
        case profilePicUrl =  "profile_pic_url"
        case planTier =  "plan_tier"
        case isDeleted =  "is_deleted"
        case role
        case stripeCustomerId = "stripe_customer_id"
        case stripeSubscriptionId = "stripe_subscription_id"
    }
}
