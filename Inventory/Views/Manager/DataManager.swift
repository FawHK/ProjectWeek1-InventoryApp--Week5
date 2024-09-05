//
//  DataManager.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//

import SwiftData
import SwiftUI


class DataManager {
    static let container: ModelContainer = {
        do {
            return try ModelContainer(for: Item.self)
        } catch {
            fatalError("Failed to import Data")
        }
    }()
    
    @MainActor
    static let previewContainer: ModelContainer = {
        do {
            let config = ModelConfiguration(isStoredInMemoryOnly: true)
            let container = try ModelContainer(for: Item.self, configurations: config)
            
            for entry in 1...3 {
                let item = Item(name: "Entry", quantity: 0,date: Date() , photo: nil, category: .furniture)
            }
            
            return container
        } catch {
            fatalError("Failed to import Data")
        }
    }()
}
