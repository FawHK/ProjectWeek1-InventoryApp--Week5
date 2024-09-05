//
//  ItemView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//

import SwiftUI
import SwiftData


struct ItemView: View {
    
    // MARK: - Properties
    
    @Environment(\.modelContext) private var context
    
    let item: Item
    
    @State private var showAlert = false
    
    @State private var quantity = 0
    
    
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            Image(systemName: item.selectedCategory.icon)
            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.subheadline)
                    .bold()
                Text("Date added: \(item.date, format: .dateTime.day().month(.twoDigits).year(.twoDigits))")
                    .font(.caption2)
                    .foregroundStyle(.gray.opacity(0.8))
            }
            
            StepperView(item: item)
            
        }
        .swipeActions {
            Button {
                showAlert.toggle()
            } label: {
                Label("Delete", systemImage: "trash")
            }
            .tint(.red)
        }
        .alert("Delete Item", isPresented: $showAlert) {
            Button(role: .destructive, action: deleteItem) {
                Text("Delete")
            }
        } message: {
            Text("Do you really want to delete \(item.name) ? Entry will be permanently deleted!")
        }
    }
    
    // MARK: - Functions
    
    private func deleteItem() {
        context.delete(item)
    }
}

#Preview {
    let container = DataManager.previewContainer  // Force early initialization
    return ItemView(item: Item(name: "hi", quantity: 0, date: Date(), photo: nil, category: .devices))
        .modelContainer(container)
}


