//
//  Constants.swift
//  LetEmCook
//
//  Created by Michael Spencer on 5/8/26.
//

import Foundation

enum AppConstants {
    static let baseURL = "https://letemcook.io"
    static let apiBaseURL = "\(baseURL)/api"
    
    static let freeTierRecipeLimit = 10
    
    enum UserDefaultsKeys {
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
        static let authToken = "authToken"
        static let userId = "userId"
    }
}



