//
//  SavedMatchView.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import SwiftUI
import SwiftData

struct SavedMatchView: View {
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \SavedVenue.createdAt, order: .reverse)
    private var savedVenues: [SavedVenue]
    
    @State private var matchedFromSaved: [MatchedVenu] = []
    
    var body: some View {
        NavigationStack {
            VenuListView(
                matchVenus: $matchedFromSaved,
                selectedVenu: { venu in
                    toggleVenus(matchVenu: venu)
                }
            )
            .onAppear { syncFromSaved() }
            .onChange(of: savedVenues) { _ in syncFromSaved() }
            .navigationTitle("Saved Matches")
        }
    }
    
    private func syncFromSaved() {
        matchedFromSaved = savedVenues.compactMap { saved in
            
            return MatchedVenu(
                id: saved.id,
                name: saved.name,
                address: saved.address,
                distance: saved.distance ?? 0,
                isSelected: saved.isSelected
            )
        }
    }
    
    private func toggleVenus(matchVenu: MatchedVenu) {
        let venuId = matchVenu.id
        
        if matchVenu.isSelected {
            
        } else {
            do {
                let predicate = #Predicate<SavedVenue> { savedVenue in
                    savedVenue.id == venuId
                }
                try modelContext.delete(model: SavedVenue.self, where: predicate)
                try modelContext.save()
            } catch {
                print("Something went wrong: \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    SavedMatchView()
}
