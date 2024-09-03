//
//  Category.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//

import Foundation
import SwiftUI

enum Categories: String, CaseIterable, Identifiable {
    case tools, furniture, devices
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .tools: "Tools"
        case .furniture: "Furniture"
        case .devices: "Devices"
        }
    }
    
    var icon: String {
        switch self {
        case .tools: "wrench.and.screwdriver"
        case .furniture: "table.furniture"
        case .devices: "tv.and.hifispeaker.fill"
        }
    }
}
