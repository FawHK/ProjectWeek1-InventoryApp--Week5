//
//  NavigatorView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 03.09.24.
//

import SwiftUI

struct NavigatorView: View {
    
    // MARK: - Body
    
    var body: some View {
        TabView {
            ItemListView()
                .tabItem {
                    Label(Tab.overview.title, systemImage: Tab.overview.icon)
                }
            CategorizedListsView()
                .tabItem {
                    Label(Tab.details.title, systemImage: Tab.details.icon)
                }
        }
//        .tabViewStyle(.automatic)
//        .background(.black)
//        .cornerRadius(30)
//        .ignoresSafeArea()
    }
}

#Preview {
    let container = DataManager.previewContainer  // Force early initialization
    return NavigatorView()
        .modelContainer(container)
}
