//
//  SavedVenu.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import Foundation
import SwiftData

@Model
final class SavedVenue {
    @Attribute(.unique) var id: String
    var name: String
    var address: String?
    var distance: Int?
    var isSelected: Bool
    var createdAt: Date

    init(id: String, name: String, address: String? = nil, distance: Int, isSelected: Bool = false, createdAt: Date = .now) {
        self.id = id
        self.name = name
        self.address = address
        self.isSelected = isSelected
        self.createdAt = createdAt
    }
}

