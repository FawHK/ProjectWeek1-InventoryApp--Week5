//
//  ItemListView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//

import SwiftUI
import SwiftData

struct ItemListView: View {
    
    // MARK: - Properties
    
    @Environment(\.modelContext) private var context
    
    @Query(sort: \Item.date, order: .reverse) private var items: [Item]
    
    @State private var showAddSheet = false
    
    @State private var deleteAlert = false
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            List {
                Section("Items") {
                    ForEach(items) { item in
                        NavigationLink {
                            ItemDetailView(item: item)
                        } label: {
                            ItemView(item: item)
                        }
                            
                    }
                }
            }
            .navigationTitle("Added Items")
            .navigationBarTitleDisplayMode(.large)
            HStack {
                Button(action: addItem) {
                    Label("Add new Item", systemImage: "plus.circle")
                        .foregroundStyle(.white)
                        .frame(width: 160, height: 40)
                        .background(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                }
                Button {
                    deleteAlert.toggle()
                } label: {
                    
                    Label("Delete All", systemImage: "trash")
                        .foregroundStyle(.white)
                        .frame(width: 160, height: 40)
                        .background(.red)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    

                }
                
            }
        }
        .sheet(isPresented: $showAddSheet) {
            ItemAddView(isPresented: $showAddSheet)
        }
        .alert("Delete All Items", isPresented: $deleteAlert) {
            Button(role: .destructive, action: deleteAllItems) {
                Text("Delete")
            }
        } message: {
            Text("Do you really want to delete All Items? Your items will be permanently deleted!")
        }
    }
    private func addItem() {
        showAddSheet.toggle()
    }
    private func deleteAllItems() {
        do {
            try context.delete(model: Item.self)
        } catch {
            print("Failed to delete all Items")
        }
    }
}

#Preview {
    let container = DataManager.previewContainer  // Force early initialization
    return ItemListView()
        .modelContainer(container)
}
