//
//  SwipeActionButtonsView.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import SwiftUI

struct SwipeActionButtonsView: View {
    
    @ObservedObject var viewModel: CardViewModel
    
    var body: some View {
        
        HStack(spacing: 35) {
            Button {
                viewModel.swipeAction = .reject
            } label: {
                Image(systemName: "xmark")
                    .fontWeight(.heavy)
                    .foregroundStyle(.red)
                    .background {
                        Circle()
                            .fill(.white)
                            .frame(width:50, height: 50)
                            .shadow(radius: 5)
                    }
            }
            .frame(width: 50, height: 50)
            
            Button {
                viewModel.swipeAction = .like
            } label: {
                Image(systemName: "heart.fill")
                    .fontWeight(.heavy)
                    .foregroundStyle(.green)
                    .background {
                        Circle()
                            .fill(.white)
                            .frame(width:50, height: 50)
                            .shadow(radius: 5)
                    }
            }
            .frame(width: 50, height: 50)
        }
    }
}

extension View {
    @ViewBuilder
    func hiddenWhenIsEmpty(_ isEmpty: Bool) -> some View {
        if isEmpty {
            EmptyView()
        } else {
            self
        }
    }
}

#Preview {
    SwipeActionButtonsView(viewModel: CardViewModel(service: CardService()))
}
