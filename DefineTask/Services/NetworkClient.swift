//
//  File.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import Foundation

protocol NetworkClient {
    func request<T: Decodable>(endpoint: Endpoint) async throws -> T
}

extension NetworkClient {
    func prepareRequest(with endpoint: Endpoint) throws -> URLRequest {
        let url = endpoint.baseURL.appendingPathComponent(endpoint.path)
        var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
        
        components?.queryItems = endpoint.queryItems
        
        guard let url = components?.url else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.httpBody = endpoint.body
        
        
        // Add headers
        endpoint.headers?.forEach {
            request.addValue($1, forHTTPHeaderField: $0)
        }
        
        return request
    }
}

enum NetworkError: Error {
    case invalidResponse
    case serverError(Int)
    case decodingError
    case unknown
}
