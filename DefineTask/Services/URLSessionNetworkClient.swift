//
//  URLSessionNetworkClient.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import Foundation

final class URLSessionNetworkClient: NetworkClient {
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func request<T>(endpoint: any Endpoint) async throws -> T where T : Decodable {
        let request = try prepareRequest(with: endpoint)
        
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw NetworkError.invalidResponse
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            print(error.localizedDescription)
            throw NetworkError.decodingError
        }
    }
}
