//
//  NavigatorView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 03.09.24.
//

import SwiftUI

struct NavigatorView: View {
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
    }
}

#Preview {
    NavigatorView()
        .modelContainer(DataManager.container)
}
