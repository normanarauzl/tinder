//
//  CardViewModel.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import Foundation
import SwiftUI

@MainActor
class CardViewModel: ObservableObject {
    @Published var cardModels = [CardModel]()
    @Published var swipeAction: SwipeAction?
    
    private let service: CardService
    
    init(service: CardService) {
        self.service = service
        Task { await fetchCardModels() }
    }
    
    func fetchCardModels() async {
        
        do {
            self.cardModels = try await service.fetchCardModels()
        } catch {
            debugPrint("Wrong!")
        }
    }
    
    func removeCard(_ card: CardModel) {
        guard let index = cardModels.firstIndex(of: card) else { return }
        cardModels.remove(at: index)
    }
}

