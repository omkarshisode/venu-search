//
//  VenuListView.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import SwiftUI

struct VenuListView: View {
    @Binding var matchVenus: [MatchedVenu]
    var selectedVenu: (MatchedVenu) -> Void
    
    var body: some View {
        List($matchVenus) { matchVenu in
            VenuCard(matchVenu: matchVenu, selectedVenu: selectedVenu)
        }
    }
}

#Preview {
    @Previewable @State var matchVenus: [MatchedVenu] = MatchedVenu.matchVenus
    VenuListView(matchVenus: $matchVenus, selectedVenu:  { _ in})
}
