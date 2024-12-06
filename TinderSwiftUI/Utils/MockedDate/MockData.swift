//
//  MockData.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import Foundation

struct MockData {
    
    static let users: [User] = [
        
        .init(
            id: UUID().uuidString,
            fullName: "Megan Fox",
            age: 37,
            email: "megan@gmail.com",
            profileImageURLs: [.model1, .model2, .model3]
        ),
        .init(
            id: UUID().uuidString,
            fullName: "David Beckham",
            age: 37,
            email: "dbecks@gmail.com",
            profileImageURLs: [.model4, .model5, .model6]
        ),
        .init(
            id: UUID().uuidString,
            fullName: "Conor McGregor",
            age: 37,
            email: "cmcgregor@gmail.com",
            profileImageURLs: [.model7, .model8, .model9]
        )
    ]
}
