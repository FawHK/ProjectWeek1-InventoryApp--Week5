//
//  ItemDetailView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 05.09.24.
//

import SwiftUI
import SwiftData
import PhotosUI

struct ItemDetailView: View {
    
    // MARK: Properties
    
    
    
    let item: Item
    
    @State private var photo: Data?
    
    @State private var photoPickerItem: PhotosPickerItem?
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            GeometryReader { proxy in
                
                
                //                Image(.devices)
                //                    .resizable()
                //                    .scaledToFill()
                //                    .frame(width: 400, height: 250)
                //                    .clipShape(UnevenRoundedRectangle(
                //                        topLeadingRadius: 50, bottomLeadingRadius: 90, bottomTrailingRadius: 50, topTrailingRadius: 90
                //                    ))
                
                
                
                
                
                
                if let data = item.photo ,let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
//                        .scaledToFill()
                        .frame(width: 393, height: 250)
                        .clipShape(UnevenRoundedRectangle(
                            topLeadingRadius: 50, bottomLeadingRadius: 90, bottomTrailingRadius: 50, topTrailingRadius: 90
                        ))
                    
                    
                } else {
                    ZStack {
                        Rectangle()
                            .foregroundStyle(.gray.opacity(0.1))
                            .clipShape(UnevenRoundedRectangle(
                                topLeadingRadius: 50, bottomLeadingRadius: 90, bottomTrailingRadius: 50, topTrailingRadius: 90
                            ))
                        
//                                                NavigationLink(destination: PhotoPickerView(photo: $photo)) {
                        Image(systemName: "camera")
                            .font(.largeTitle)
                            .foregroundStyle(.white.opacity(0.1))
//                                                }
                    }
                    .frame(height: 250)
                }
            }
        }
    }
}

#Preview {
    //    let container = DataManager.previewContainer  // Force early initialization
    //    return ItemDetailView(item: Item(name: "", quantity: 0, date: Date(), photo: nil, category: .devices))
    //        .modelContainer(container)
    //
    let container = DataManager.previewContainer  // Force early initialization
    
    // Load a sample image from the asset catalog and convert it to Data
    let sampleImage = UIImage(named: "placeholderImage") // Replace with your placeholder image name
    let imageData = sampleImage?.pngData() // Convert UIImage to Data
    
    return ItemDetailView(item: Item(name: "Sample Item", quantity: 1, date: Date(), photo: imageData, category: .devices))
        .modelContainer(container)
    
}
