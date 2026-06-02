//
//  APIService.swift
//  LetEmCook
//
//  Created by Michael Spencer on 5/21/26.
//

import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case noData
    case decodingError(Error)
    case serverError(Int, String)
    case netWorkError(Error)
    case unauthorized
    case rateLimited
    
    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL"
        case .noData: return "No Data recieved"
        case .decodingError(let error): return "Failed to parse response: \(error.localizedDescription)"
        case .serverError(let code, let message): return "Server error (\(code)): \(message)"
        case .netWorkError(let error): return error.localizedDescription
        case .unauthorized: return "Unauthorized"
        case .rateLimited: return "Rate Limited, please try again later."
        }
    }
}

actor APIService {
    static let shared = APIService()
    
    private let session: URLSession
    private let decoder: JSONDecoder
    private var authToken: String?
    
    private init() {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 30
        config.timeoutIntervalForResource = 30
        self.session = URLSession(configuration: config)
        self.decoder = JSONDecoder()
    }
    
    func setAuthToken(_ token: String?){
        self.authToken = token
    }
    
    private func buildURL(_ path: String, queryParams: [String: String] = [:]) throws -> URL {
        var components = URLComponents(string: AppConstants.apiBaseURL + path)
        if !queryParams.isEmpty {
            components?.queryItems = queryParams.map{URLQueryItem(name: $0.key, value: $0.value)}
        }
        guard let url = components?.url else {throw APIError.invalidURL }
        return url
    }
    
    private func addAuthHeader(to request: inout URLRequest) {
        if let token = authToken {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
    }
    
    private func execute<T: Decodable>(_ request: URLRequest) async throws -> T {
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch {
            throw APIError.netWorkError(error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.noData
        }
        
        switch httpResponse.statusCode {
        case 200...299:
            do {
                return try decoder.decode(T.self, from: data)
            } catch {
                // Print Raw Json
                if let json = String(data: data, encoding: .utf8) {
                    print("Decode Failed. Raw JSON:\n\(json)")
                }
                print("Decode error detail: \(error)")
                throw APIError.decodingError(error)
            }
        case 401:
            throw APIError.unauthorized
        case 429:
            throw APIError.rateLimited
        default:
            let message = (try? decoder.decode(ServerErrorBody.self, from: data))?.error ?? String(data: data, encoding: .utf8) ?? "Unknown Error"
            throw APIError.serverError(httpResponse.statusCode, message)
        }
    }
    
    private func get<T: Decodable>(_ path: String, queryParams: [String: String] = [:]) async throws -> T {
        let url = try buildURL(path, queryParams: queryParams)
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        addAuthHeader(to: &request)
        return try await execute(request)
    }
    
    private func post<T: Decodable, B: Encodable>(_ path: String, body: B?) async throws -> T{
        let url = try buildURL(path)
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        addAuthHeader(to: &request)
        request.httpBody = try JSONEncoder().encode(body)
        return try await execute(request)
    }
    
    private func put<T: Decodable, B: Encodable>(_ path: String, body: B) async throws -> T {
        let url = try buildURL(path)
        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        addAuthHeader(to: &request)
        request.httpBody = try JSONEncoder().encode(body)
        return try await execute(request)
    }
    
    private func delete<T: Decodable>(_ path: String) async throws -> T {
        let url = try buildURL(path)
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        addAuthHeader(to: &request)
        return try await execute(request)
    }
    
    func getExplorerRecipes(
        search: String? = nil,
        category: String? = nil,
        calorieRange: String? = nil,
        limit: Int = 18,
        offset: Int = 0
    ) async throws -> (recipes: [ExploreRecipe], hasMore: Bool){
        var params: [String: String] = ["limit": "\(limit)", "offset": "\(offset)"]
        if let search = search, !search.isEmpty { params["search"] = search }
        if let category = category, !category.isEmpty { params["category"] = category }
        if let calorieRange = calorieRange, !calorieRange.isEmpty { params["calorieRange"] = calorieRange }
        let response: ExploreRecipeResponse = try await get("/explore-recipes", queryParams: params)
        return (response.recipes, response.hasMore)
    }
    
    func getRecipeCategories(
        search: String? = nil,
        limit: Int = 18,
        offset: Int = 0
    ) async throws -> (categories: [RecipeCategory], hasMore: Bool){
        var params: [String: String] = ["limit": "\(limit)", "offset": "\(offset)"]
        if let search = search, !search.isEmpty { params["search"] = search}
        let response: ExploreCategoryResponse = try await get("/categories",
            queryParams: params)
        return (response.recipeCategories, response.hasMore)
    }
    
    func getRecipesPublicFallback() async throws -> [ExploreRecipe] {
        let (recipes, _) = try await getExplorerRecipes(limit: 50)
        return recipes
    }
}



private struct ExploreRecipeResponse: Decodable, Sendable {
    let recipes: [ExploreRecipe]
    let hasMore: Bool
}

private struct ExploreCategoryResponse: Decodable, Sendable {
    let recipeCategories: [RecipeCategory]
    let hasMore: Bool
}

private struct ServerErrorBody: Decodable {
    let error: String
}
