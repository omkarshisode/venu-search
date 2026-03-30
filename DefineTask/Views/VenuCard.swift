//
//  VenuCard.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import SwiftUI

struct VenuCard: View {
    @Binding var matchVenu: MatchedVenu
    var selectedVenu: (MatchedVenu) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(matchVenu.name)
                .font(.headline)
                .lineLimit(2)
            
            Text(matchVenu.address ?? "No address found")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(2)
            
            Text("distance: \(matchVenu.distance) km")
                .font(.caption)
                .foregroundColor(.secondary)
            
            HStack {
                Spacer()
                Button(action: {
                    matchVenu.isSelected.toggle()
                    selectedVenu(matchVenu)
                }, label: {
                    if matchVenu.isSelected {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                    } else {
                        Image(systemName: "star")
                    }
                })
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(15)
        .shadow(color: .black.opacity(8.0), radius: 6, x: 0, y: 3)
        
    }
}

#Preview {
    @Previewable @State var matchVenu = MatchedVenu.matchVenu
    VenuCard(matchVenu: $matchVenu, selectedVenu: {_ in })
}
