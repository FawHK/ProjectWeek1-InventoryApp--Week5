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
        VStack {
            Text(item.name)
                .font(.largeTitle)
                .bold()
 

                if let data = item.photo ,let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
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
                        
                        Image(systemName: "camera")
                            .font(.largeTitle)
                            .foregroundStyle(.white.opacity(0.1))
 
                    }
                    .frame(height: 250)
                    
                }

            Divider()
                .padding()
                .padding(.bottom, 50)
        
            VStack {
                HStack {
                    Text("Category: ")
                        .font(.title3)
                    
                    Text(item.selectedCategory.title)
                        .font(.title3)
                        .bold()
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.red.opacity(0.3))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                
                HStack {
                    Text("Date Added: ")
                        .font(.title3)
                    
                    Text(item.date, format: .dateTime.day(.defaultDigits).month(.wide).year())
                        .font(.title3)
                        .bold()
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.blue.opacity(0.3))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                
                HStack {
                    Text("Quantity: ")
                        .font(.title3)
                    
                    Text(String(item.quantity))
                        .font(.title3)
                        .bold()
                    Text("Pcs.")
                        .padding(.top, 6)
                        .font(.footnote)
                        .bold()
                
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.mint.opacity(0.3))
                .clipShape(RoundedRectangle(cornerRadius: 20))
             
                Spacer()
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
