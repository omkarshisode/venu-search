//
//  AllMatchView.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import SwiftUI
import SwiftData

struct AllMatchView: View {
    @StateObject private var viewModel: VenuViewModel
    @Environment(\.modelContext) private var modelContext
    
    @Query()
    private var saveVenue: [SavedVenue]
    
    init() {
        let client = URLSessionNetworkClient()
        let repository = VenusRepository(client: client)
        _viewModel = StateObject(wrappedValue: VenuViewModel(repository: repository))
    }
    
    var body: some View {
        NavigationStack {
            Group {
                VStack {
                    if !viewModel.venus.isEmpty {
                        let savedIds = Set(saveVenue.map(\.id))
                        
                        let modifiedVenues = viewModel.venus.map { venu in
                            var updated = venu
                            updated.isSelected = savedIds.contains(venu.id)
                            return updated
                        }
                        
                        VenuListView(matchVenus:.constant(modifiedVenues)) { selectedVenu in
                            saveVenue(matchVenu: selectedVenu)
                        }
                    }
                    
                    if viewModel.isLoading {
                        VStack {
                            ProgressView()
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    
                    if let error = viewModel.errorMessage {
                        VStack {
                            Text(error)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .contentShape(Rectangle())
                    }
                }
            }
        }
        .onAppear {
            viewModel.fetchVenus()
        }
        .navigationTitle(Screens.allMatch.rawValue)
    }
    
    private func saveVenue(matchVenu: MatchedVenu) {
        let id = matchVenu.id
        
        do {
            if matchVenu.isSelected {
                let descriptor = FetchDescriptor<SavedVenue>(predicate: #Predicate<SavedVenue> { $0.id == id })
                
                let existingVenues = try modelContext.fetch(descriptor)
                if existingVenues.isEmpty == false {
                    return
                }
                
                let saved = SavedVenue(id: matchVenu.id, name: matchVenu.name, address: matchVenu.address, distance: matchVenu.distance, isSelected: matchVenu.isSelected)
                modelContext.insert(saved)
                try modelContext.save()
                
            } else {
                
                let predicate = #Predicate<SavedVenue> { savedVenue in
                    savedVenue.id == id
                }
                try modelContext.delete(model: SavedVenue.self, where: predicate)
                try modelContext.save()
            }
        } catch {
            print(error.localizedDescription)
        }
    }
    
}

#Preview {
    AllMatchView()
}
