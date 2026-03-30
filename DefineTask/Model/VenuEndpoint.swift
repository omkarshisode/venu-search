//
//  VenuEndpoint.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import Foundation

struct VenuEndpoint: Endpoint {
    
    var baseURL: URL {
        URL(string: "https://api.foursquare.com")!
    }
    
    var path: String {
        "/v2/venues/search"
    }
    
    var method: HTTPMethod {
        .get
    }
    
    var headers: [String : String]? { nil }
    
    var queryItems: [URLQueryItem]? 
    
    var body: Data? { nil }
}
