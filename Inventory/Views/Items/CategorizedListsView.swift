//
//  ItemsDetailView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 03.09.24.
//

import SwiftUI
import SwiftData

struct CategorizedListsView: View {
    
    // MARK: - Properties
    
    @Environment(\.modelContext) private var context
    
    @Query(filter: #Predicate<Item> { item in
        item.category == "Tools"
    })
    private var tools: [Item]
    
    @Query(filter: #Predicate<Item> { item in
        item.category == "Devices"
    })
    private var devices: [Item]
    
    @Query(filter: #Predicate<Item> { item in
        item.category == "Furniture"
    })
    private var furniture: [Item]
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            List {
                Section("Devices") {
                    ForEach(devices) { device in
                        ItemView(item: device)
                        
                    }
                }
                Section("Tools") {
                    ForEach(tools) { tool in
                        ItemView(item: tool)
                        
                    }
                }
                Section("Furniture") {
                    ForEach(furniture) { furniture in
                        ItemView(item: furniture)
                        
                    }
                }
            }
            .navigationTitle("Categories")
        }
    }
}

#Preview {
    CategorizedListsView()
        .modelContainer(DataManager.container)
}
