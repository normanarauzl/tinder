//
//  CardModel.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import Foundation

struct CardModel {
    let user: User
}

extension CardModel: Equatable {
    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id
    }
}

extension CardModel: Identifiable {
    var id: String { user.id }
}
