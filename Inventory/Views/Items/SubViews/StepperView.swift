//
//  StepperView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 05.09.24.
//

import SwiftUI
import SwiftData

struct StepperView: View {
    
    // MARK: - Properties
    
    @Environment(\.modelContext) private var context
    
    @Environment(\.dismiss) private var dismiss
    
    var item: Item
    
    @State private var deleteAlert = false
    
    // MARK: - Body
    
    var body: some View {
        HStack(alignment: .center) {
            Button(action: decreaseItemQty) {
                Image(systemName: "minus.circle")
            }
            .buttonStyle(BorderlessButtonStyle())
            .tint(item.quantity <= 1 ? .red : .blue)
            
            Text("\(item.quantity)")
                .font(.footnote)
                .padding(.horizontal, 5)
                .frame(maxWidth: 28 ,alignment: .center)
            
            
            Button(action: increaseItemQty) {
                Image(systemName: "plus.circle")
            }
            .buttonStyle(BorderlessButtonStyle())
            .tint(.green)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        
        .alert("Delete item", isPresented: $deleteAlert) {
            Button(role: .destructive, action: deleteItem) {
                Text("delete")
            }
        } message: {
            Text("Attention!! this will delete your Item permanently")
        }
    }
    
    // MARK: - Functions
    
    private func increaseItemQty() {
        if item.quantity >= 0 {
            item.quantity += 1
        }
    }
    
    private func decreaseItemQty() {
        if item.quantity > 1 {
            item.quantity -= 1
        } else {
            deleteAlert.toggle()
        }
    }
    private func deleteItem() {
        context.delete(item)
        dismiss()
    }
}

#Preview {
    let container = DataManager.previewContainer
    return StepperView(item: Item(name: "", quantity: 0, date: Date(), photo: nil, category: .devices))
        .modelContainer(container)
}
