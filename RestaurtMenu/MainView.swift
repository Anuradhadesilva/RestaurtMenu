//
//  MainView.swift
//  RestaurtMenu
//
//  Created by De Silva Anuradha on 2025-09-30.
//

import SwiftUI

struct MainView:View {
    @EnvironmentObject var viewModel:OrderViewModel;
    var body: some View {
        NavigationStack{
            List(viewModel.menuItems){ items in
                HStack{
                    VStack{
                        Text(items.name)
                            .font(.headline)
                        Text("$\(items.price, specifier: "%.2f")")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    Button(action: {
                        viewModel.add(item: items)
                    }){
                        Image(systemName: "plus.circle.fill")
                    }
                }
                .padding(.vertical,4)
            }
            .navigationTitle("Menu")
        }
    }
}
