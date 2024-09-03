//
//  InventoryMainView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//

import SwiftUI

struct InventoryMainView: View {
    var body: some View {
       NavigatorView()
    }
}

#Preview {
    InventoryMainView()
        .modelContainer(DataManager.container)
}
