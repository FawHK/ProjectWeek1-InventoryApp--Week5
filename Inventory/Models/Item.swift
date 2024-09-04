//
//  Items.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//


import SwiftData
import SwiftUI

@Model
class Item: Identifiable {
    let id = UUID()
    
    var name: String
    var quantity: Int
    var date: Date
    var photo: String
    var category: String
    
    var selectedCategory: Categories {
        Categories(rawValue: category) ?? .devices
    }
    

    
    init(name: String, quantity: Int,date: Date , photo: String, category: Categories ) {
        self.name = name
        self.quantity = quantity
        self.date = date
        self.photo = photo
        self.category = category.rawValue
    }
}
