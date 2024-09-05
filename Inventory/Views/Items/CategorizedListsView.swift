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
        item.category == "tools"
    })
    private var tools: [Item]
    
    @Query(filter: #Predicate<Item> { item in
        item.category == "devices"
    })
    private var devices: [Item]
    
    @Query(filter: #Predicate<Item> { item in
        item.category == "furniture"
    })
    private var furniture: [Item]
    
    private var TotalItems: Int {
        let toolsSum = tools.reduce(0) { $0 + $1.quantity }
        let devicesSum = devices.reduce(0) { $0 + $1.quantity }
        let furnitureSum = furniture.reduce(0) { $0 + $1.quantity }
        return toolsSum + devicesSum + furnitureSum
    }
    
    // MARK: - Body
    
   var body: some View {
       
//       var _ = print(devices.first?.quantity) PRINT IF THERE IS ITEMS IN ARRAY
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
            HStack {
                Text("Total entered Items:")
                    .bold()
                
                Text(String(TotalItems))
                    .fontWeight(.heavy)
                    .foregroundStyle(.red)
                   
                
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.gray.opacity(0.3))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding()
           
            
            .navigationTitle("Categories")
        }
    }
}

#Preview {
    let container = DataManager.previewContainer  // Force early initialization
    return CategorizedListsView()
        .modelContainer(container)
}
