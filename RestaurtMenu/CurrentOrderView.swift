//
//  CurrentOrderView.swift
//  RestaurtMenu
//
//  Created by De Silva Anuradha on 2025-09-30.
//
import SwiftUI

struct CurrentOrderView: View {
    @EnvironmentObject var viewModel: OrderViewModel;
    var body: some View {
        NavigationStack{
            VStack{
                List{
                    ForEach(viewModel.currentOrderitems){item in
                        HStack {
                                                    Text(item.name)
                                                    Spacer()
                                                    Text("$\(item.price, specifier: "%.2f")")
                                                }
                    }
                }
            }
            .navigationTitle("Current Order")
        }
    }
}
