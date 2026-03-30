//
//  SideMenuView.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import SwiftUI

struct SideMenuView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            Text("Menu")
                .font(.title)
                .bold()
            
            NavigationLink("All Match", destination: AllMatchView())
            NavigationLink("Saved Match", destination: SavedMatchView())
            
            Spacer()
        }
        .padding()
        .background(Color.white)
    }
}
