//
//  Photos.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 04.09.24.
//

import Foundation
import SwiftUI

enum Photos: String, CaseIterable, Identifiable {
    case tools, devices, furniture
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .tools: "Tools"
        case .devices: "Devices"
        case .furniture: "Furniture"
        }
    }
    
    var photo: Image {
        switch self {
        case .tools: Image(.tools)
        case .devices: Image(.devices)
        case .furniture: Image(.furnitrue)
        }
    }
}
