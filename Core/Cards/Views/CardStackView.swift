//
//  CardStackView.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import SwiftUI

struct CardStackView: View {
    
    @StateObject var viewModel = CardViewModel(service: CardService())
    
    var body: some View {
        VStack(spacing: 15) {
            ZStack {
                ForEach (viewModel.cardModels) {
                    CardView(cardModel: $0, viewModel: viewModel)
                }
            }
            
            SwipeActionButtonsView(viewModel: viewModel)
                .hiddenWhenIsEmpty(viewModel.cardModels.isEmpty)
        }
    }
}

#Preview {
    CardStackView()
}
