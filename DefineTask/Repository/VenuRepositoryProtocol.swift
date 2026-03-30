//
//  VenuRepositoryProtocol.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import Foundation

protocol VenuRepositoryProtocol {
    func fetchVenus(for location: String) async throws -> [MatchedVenu]
}
