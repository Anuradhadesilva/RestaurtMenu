//
//  ContentView.swift
//  RestaurtMenu
//
//  Created by De Silva Anuradha on 2025-09-30.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = OrderViewModel()
    var body: some View {
        TabView{
            MainView()
                .tabItem {
                    Label("Menu", systemImage: "menucard")
                                }
            CurrentOrderView()
                           .tabItem {
                               Label("Order", systemImage: "list.bullet.clipboard")
                           }
                           // This badge shows how many items are in the order
                           .badge(viewModel.currentOrderitems.count)
            
        }
        .environmentObject(viewModel)
    }
}

#Preview {
    ContentView()
}
