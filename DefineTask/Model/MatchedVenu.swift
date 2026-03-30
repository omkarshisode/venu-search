//
//  MatchedVenu.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import Foundation

struct MatchedVenu: Identifiable {
    let id: String
    let name: String
    let address: String?
    let distance: Int
    var isSelected: Bool
}

extension MatchedVenu {
    static var matchVenu = MatchedVenu(id: UUID().uuidString, name: "Banner", address: "Pan club road", distance: 5, isSelected: true)
    
    static var matchVenus = [
        MatchedVenu(id: UUID().uuidString, name: "Banner", address: "Pan club road", distance: 5, isSelected: true),
        MatchedVenu(id: UUID().uuidString, name: "Banner", address: "Pan club road", distance: 5, isSelected: true),
        MatchedVenu(id: UUID().uuidString, name: "Banner", address: "Pan club road", distance: 5, isSelected: true),
        MatchedVenu(id: UUID().uuidString, name: "Banner", address: "Pan club road", distance: 5, isSelected: true),
        MatchedVenu(id: UUID().uuidString, name: "Banner", address: "Pan club road", distance: 5, isSelected: true)
    ]
}
