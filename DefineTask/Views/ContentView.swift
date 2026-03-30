//
//  ContentView.swift
//  DefineTask
//
//  Created by Omkar Shisode on 28/03/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var isSidebarOpen:Bool = false
    @State private var selectedItem: Screens = .allMatch
    
    var body: some View {
        ZStack(alignment: .leading) {
            // Main content
            NavigationStack {
                VStack {
                    if selectedItem == .allMatch {
                        AllMatchView()
                    } else {
                        SavedMatchView()
                    }
                }
            }.toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    HamburgerButton(isOpen: $isSidebarOpen)
                }
            }
            
            // Dim overlay
            if isSidebarOpen {
                Color.black.opacity(0.35)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            isSidebarOpen = false
                        }
                    }
            }
            
            // Slide-in sidebar
            SidebarDrawer(selectedItem: $selectedItem, isOpen: $isSidebarOpen)
                .offset(x: isSidebarOpen ? 0 : -400)
                .animation(.easeInOut(duration: 0.3), value: isSidebarOpen)
        }
    }
}

struct SidebarDrawer: View {
    @Binding var selectedItem: Screens
    @Binding var isOpen: Bool
    
    let items: [(Screens, String, Int?)] = [ 
        (.allMatch,   "checkmark.circle.fill",           24),
        (.savedMatch, "bookmark.fill",           nil),
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
            Text("Menu")
                .font(.title2.weight(.medium))
                .foregroundStyle(Color.blue)
                .padding(.horizontal, 20)
                .padding(.top, 60)
                .padding(.bottom, 16)
            
            // Menu items
            ForEach(items, id: \.0) { item in
                Button {
                    selectedItem = item.0
                    withAnimation { isOpen = false }
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: item.1)
                            .frame(width: 22)
                        Text(item.0.rawValue)
                            .font(.body)
                        Spacer()
//                        if let badge = item.2 {
//                            Text("\(badge)")
//                                .font(.caption)
//                                .foregroundStyle(.secondary)
//                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(
                        selectedItem == item.0
                        ? Color.blue.opacity(0.12)
                        : Color.clear
                    )
                    .clipShape(
                        RoundedRectangle(cornerRadius: 24)
                            .offset(x: -12)
                    )
                    .foregroundStyle(
                        selectedItem == item.0 ? .blue : .primary
                    )
                }
                .padding(.trailing, 12)
            }
            
            Spacer()
        }
        .frame(width: 280)
        .background(.background)
    }
}

struct HamburgerButton: View {
    @Binding var isOpen: Bool
    
    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.3)) {
                isOpen.toggle()
            }
        } label: {
            VStack(spacing: 5) {
                ForEach(0..<3, id: \.self) { _ in
                    Rectangle()
                        .frame(width: 20, height: 2)
                        .foregroundStyle(.primary)
                }
            }
        }
    }
}

enum Screens: String {
    case allMatch = "All Match"
    case savedMatch = "Saved Match"
}

#Preview {
    ContentView()
}
