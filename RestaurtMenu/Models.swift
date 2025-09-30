//
//  Models.swift
//  RestaurtMenu
//
//  Created by De Silva Anuradha on 2025-09-30.
//

import Foundation

struct MenuItem: Identifiable,Hashable {
    let id = UUID() // Unique identifier
      let name: String
      let price: Double
      let category: String
}
