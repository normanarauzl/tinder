//
//  CardService.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import Foundation

struct CardService {
    
    func fetchCardModels() async throws -> [CardModel] {
        MockData.users.map { CardModel(user: $0) }
    }
}
