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
    
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.subheadline)
                    .bold()
                Text("Date added: \(item.date, format: .dateTime.day().month(.twoDigits).year(.twoDigits))")
                    .font(.caption2)
                    .foregroundStyle(.gray.opacity(0.8))
            }
//            Text(item.selectedCategory.title)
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
    private func deleteItem() {
        context.delete(item)
    }
}

//#Preview {
//    ItemView(item: Item(name: "Table", quantity: 0, date: Date(), photo: ""))
//        .modelContainer(DataManager.previewContainer)
//}
