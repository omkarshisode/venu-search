//
//  VenuViewModel.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import Foundation
import Combine
import SwiftData

@MainActor
final class VenuViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var venus: [MatchedVenu] = []
    @Published var errorMessage: String?
    
    private let venusRepository: VenuRepositoryProtocol
    
    init(repository: VenuRepositoryProtocol) {
        self.venusRepository = repository
    }
    
    func fetchVenus() {
        Task {
            isLoading = true
            defer { isLoading = false }
            
            do {
                venus = try await venusRepository.fetchVenus(for: "")
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
