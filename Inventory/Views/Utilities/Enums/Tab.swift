//
//  Tab.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//

import Foundation


enum Tab: String, CaseIterable, Identifiable {
    case overview, details
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .overview: "Overview"
        case .details: "Details"
        }
    }
    
    var icon: String {
        switch self {
        case .overview: "house.fill"
        case .details: "list.bullet.rectangle"
        }
    }
}
