//
//  VenusRepository.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import Foundation

final class VenusRepository: VenuRepositoryProtocol {
    let client: NetworkClient
    
    init(client: NetworkClient) {
        self.client = client
    }
    
    func fetchVenus(for location: String) async throws -> [MatchedVenu] {
        var venuEndpoint = VenuEndpoint()
        let queryItems = [
            URLQueryItem(name: "ll", value: "40.7484,-73.9857"),
            URLQueryItem(name: "oauth_token", value: "NPKYZ3WZ1VYMNAZ2FLX1WLECAWSMUVOQZOIDBN53F3LVZBPQ"),
            URLQueryItem(name: "v", value: "20180616")
        ]
        venuEndpoint.queryItems = queryItems
        let response: VenuResponse = try await client.request(endpoint: venuEndpoint)
        let venus = response.response.venues
        
        let matchedVenus = venus.map { MatchedVenu(id: $0.id, name: $0.name, address: $0.location.address ?? "", distance: $0.location.distance, isSelected: false)}
        
        return matchedVenus
    }
    
}

