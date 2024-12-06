//
//  User.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import Foundation
import SwiftUI

struct User: Identifiable {
    let id: String
    let fullName: String
    let age: Int
    let email: String
    let profileImageURLs: [ImageResource]
}
