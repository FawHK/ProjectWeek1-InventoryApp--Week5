//
//  ItemAddView.swift
//  Inventory
//
//  Created by Fawwaz Hajj Khalid on 02.09.24.
//

import SwiftUI

struct ItemAddView: View {
    
    // MARK: - Properties
    
    @Environment(\.modelContext) private var context
    
    @State private var name = ""
    @State private var quantity = 0
    @State private var date = Date()
    @State private var photo = ""
    @State private var selectedCategory: Categories = .devices
    @State private var pics: [String] = ["furnitrueImage", "devicesImage", "toolsImage"]
    
    @Binding var isPresented: Bool
    
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Item") {
                    
                    HStack {
                        TextField("Enter item name", text: $name)
                        
                        Picker("", selection: $selectedCategory) {
                            ForEach(Categories.allCases) { category in
                                Label("\(category.title)", systemImage: category.icon)
                                    .tag(category)
                            }
                        }
                    }
                }
                Section("Quantity") {
                    TextField("Enter Quantity", value: $quantity, formatter: NumberFormatter())
                        .keyboardType(.numberPad)
                }
                Section("Choose Photo") {
                    Picker("", selection: $photo) {
                        ForEach(pics, id: \.self) { pic in
                            HStack {
                                Image(pic)
                                    .resizable()
                                    .frame(width: 40, height: 40)
                                    .clipShape(Circle())
                                Text("\(pic)")
                            }
                            .tag(pic)
                        }
                    }
                    .pickerStyle(.wheel)
                }
                Section("Date") {
                    DatePicker("Select Date", selection: $date)
                        .datePickerStyle(.compact)
                        
                }
                
            }
            .navigationTitle("Add new Item")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(action: dismissSheet ) {
                        Image(systemName: "xmark.circle")
                    }
                    .tint(.red)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(action: addItem ) {
                        Text("Save")
                    
                    }
                }
            }
        }
    }
    private func addItem() {
        
        let item = Item(name: name, quantity: quantity,date: date , photo: photo, category: selectedCategory)
//        if item.selectedCategory == .devices  {
//            context.insert(item)
//        } else if item.selectedCategory == .furniture {
//            context.insert(item)
//        } else {
//            context.insert(item)
//        }
        context.insert(item)
        name = ""
        quantity = 0
        
        dismissSheet()
        
    }
    
    // MARK: - Functions
    
    private func dismissSheet() {
        isPresented = false
    }
}

#Preview {
    ItemAddView(isPresented: .constant(false))
        .modelContainer(DataManager.container)
}
