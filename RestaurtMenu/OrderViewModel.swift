//
//  OrderViewModel.swift
//  RestaurtMenu
//
//  Created by De Silva Anuradha on 2025-09-30.
//

import Foundation

class OrderViewModel:ObservableObject{
    @Published var menuItems:[MenuItem] = []
    @Published var currentOrderitems:[MenuItem] = []
    
    var totalPrice:Double{
        return currentOrderitems.reduce(0) { $0 + $1.price }
    }
    
    init(){
        loadMenu()
    }
    
    func add(item:MenuItem){
        currentOrderitems.append(item)
    }
    
    private func loadMenu(){
        menuItems = [
                    MenuItem(name: "Margherita Pizza", price: 12.50, category: "Pizza"),
                    MenuItem(name: "Carbonara Pasta", price: 15.00, category: "Pasta"),
                    MenuItem(name: "Caesar Salad", price: 9.75, category: "Salads"),
                    MenuItem(name: "Tiramisu", price: 7.00, category: "Desserts"),
                    MenuItem(name: "Water", price: 2.00, category: "Drinks")
                ]
    }
}
