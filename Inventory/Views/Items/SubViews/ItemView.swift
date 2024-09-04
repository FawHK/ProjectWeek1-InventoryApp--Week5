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
            
            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.subheadline)
                    .bold()
                Text("Date added: \(item.date, format: .dateTime.day().month(.twoDigits).year(.twoDigits))")
                    .font(.caption2)
                    .foregroundStyle(.gray.opacity(0.8))
            }
            
            HStack(alignment: .center) {
                Button(action: decreaseItemQty) {
                    Image(systemName: "minus.circle")
            }
                .buttonStyle(BorderlessButtonStyle())
               
                Text("\(item.quantity)")
                    .font(.footnote)
                    .padding(.horizontal, 3)
                    .frame(maxWidth: 20 ,alignment: .center)
                
       
                Button {
                    increaseItemQty()
                } label: {
                Image(systemName: "plus.circle")
                        .resizable()
                        .frame(width: 18, height: 18)
                }
                .buttonStyle(BorderlessButtonStyle())
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            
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
    
    private func increaseItemQty() {
        if item.quantity >= 0 {
            item.quantity += 1
        }
    }
    
    private func decreaseItemQty() {
        if item.quantity > 0 {
            item.quantity -= 1
        } else if item.quantity <= 0 {
            context.delete(item)
        }
    }
}
#Preview {
    let container = DataManager.previewContainer  // Force early initialization
    return ItemView(item: Item(name: "hi", quantity: 0, date: Date(), photo: "", category: .devices))
        .modelContainer(container)
}


