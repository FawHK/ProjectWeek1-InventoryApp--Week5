//
//  InventoryApp.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//

import SwiftUI

@main
struct InventoryApp: App {
    var body: some Scene {
        WindowGroup {
            InventoryMainView()
                .modelContainer(DataManager.container)
                .preferredColorScheme(.dark)
            
        }
    }
}
