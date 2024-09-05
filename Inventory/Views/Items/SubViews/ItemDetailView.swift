//
//  ItemDetailView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 05.09.24.
//

import SwiftUI

struct ItemDetailView: View {
    
    // MARK: Properties
    
    let item: Item

    
    // MARK: - Body
    
    var body: some View {
        VStack {
            if let data = item.photo ,let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
            }
        }
    }
}

#Preview {
    let container = DataManager.previewContainer  // Force early initialization
    return ItemDetailView(item: Item(name: "", quantity: 0, date: Date(), photo: Data(), category: .devices))
        .modelContainer(container)
}
