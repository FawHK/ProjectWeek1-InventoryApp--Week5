//
//  PhotoView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 05.09.24.
//

import SwiftUI
import PhotosUI

struct PhotoPickerView: View {
    
    // MARK: - Properties
    
    @State private var photoPickerItem: PhotosPickerItem?
    @Binding var photo: Data?
    
    
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            PhotosPicker("Select Photo", selection: $photoPickerItem, matching: .images)
                Image(systemName: "camera.fill")
                .foregroundStyle(.blue)
                
            
            if let photo,let image = UIImage(data: photo) {
                Image(uiImage: image)
                    .resizable()
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
            }
        }
        .foregroundStyle(.blue)
        
        .onChange(of: photoPickerItem) {
            Task {
                if let data = try? await photoPickerItem?.loadTransferable(type: Data.self) {
                    photo = data
                } else {
                    print("Failed")
                }
            }
        }
    }
}


