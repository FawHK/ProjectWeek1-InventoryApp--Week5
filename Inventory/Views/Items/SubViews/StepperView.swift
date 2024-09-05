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
    
    var item: Item
    
    @State private var deleteAlert = false
    
    // MARK: - Body
    
    var body: some View {
        HStack(alignment: .center) {
            Button {
                decreaseItemQty()
                if item.quantity < 1 {
                    deleteAlert.toggle()
                }
            } label: {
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
                //                        .resizable()
                //                        .frame(width: 18, height: 18)
            }
            .buttonStyle(BorderlessButtonStyle())
            .tint(.green)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        
        .alert("Delete item", isPresented: $deleteAlert) {
            Button(role: .destructive, action: decreaseItemQty) {
                Text("delete")
            }
        } message: {
            Text("Attention!! this will delete your Item permanently")
        }
    }
    private func increaseItemQty() {
        if item.quantity >= 0 {
            item.quantity += 1
        }
    }
    
    private func decreaseItemQty() {
        if item.quantity > 0 {
            item.quantity -= 1
        } else if item.quantity < 1 {
//            deleteAlert.toggle()
            context.delete(item)
        }
    }
}

#Preview {
    let container = DataManager.previewContainer
    return StepperView(item: Item(name: "", quantity: 0, date: Date(), photo: nil, category: .devices))
        .modelContainer(container)
}
