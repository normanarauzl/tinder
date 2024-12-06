//
//  CardView.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 8/11/24.
//

import SwiftUI

private typealias Contents = SizeConstants

struct CardView: View {
    @ObservedObject var viewModel: CardViewModel
    
    @State private var xOffset: CGFloat = 0
    @State private var degrees: Double = 0
    @State private var currentImageIndex: Int = 0
    @State private var showProfileModal: Bool = false
    
    private let cardModel: CardModel
    
    private var currentImage: ImageResource {
        cardModel.user.profileImageURLs[currentImageIndex]
    }
    
    private var imageCount: Int {
        user.profileImageURLs.count
    }
    
    private var user: User {
        cardModel.user
    }
    
    init(cardModel: CardModel, viewModel: CardViewModel) {
        self.cardModel = cardModel
        self.viewModel = viewModel
    }
    
    var body: some View {
        ZStack (alignment: .bottom) {
            ZStack(alignment: .top) {
                Image(user.profileImageURLs[currentImageIndex])
                    .resizable()
                    .scaledToFill()
                    .frame(width: Contents.cardWidth, height: Contents.cardHeight)
                    .overlay {
                        ImageScrollingOverlay(currentImageIndex: $currentImageIndex,
                                              imageCount: imageCount)
                    }
                
                CardImageIndicatorView(currentIndexImage: currentImageIndex,
                                       imageCount: imageCount)
                
                SwipeActionIndicatorView(xOffSet: $xOffset,
                                         screenCutOff: Contents.screenCutOff)
            }
            
            UserInfoView(showProfile: $showProfileModal, user: user)
        }
        .fullScreenCover(isPresented: $showProfileModal) {
            UserProfileView(user: user)
        }
        .onReceive(viewModel.$swipeAction) { onReceiveSwipeAction($0) }
        .frame(width: Contents.cardWidth, height: Contents.cardHeight)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .offset(x: xOffset)
        .rotationEffect(.degrees(degrees))
        .animation(.snappy, value: xOffset)
        .gesture(
            DragGesture()
                .onChanged(onValueChanged)
                .onEnded(onDragEnded)
        )
    }
}

private extension CardView {
    
    func returnToCenter() {
        xOffset = 0
        degrees = 0
    }
    
    func swipeRight() {
        
        withAnimation {
            xOffset = 500
            degrees = 12
        } completion: {
            viewModel.removeCard(cardModel)
        }
    }
    
    func swipeLedft() {
        withAnimation {
            xOffset = -500
            degrees = -12
        } completion: {
            viewModel.removeCard(cardModel)
        }
    }
}

private extension CardView {
    
    func onValueChanged(_ value: _ChangedGesture<DragGesture>.Value) {
        withAnimation(.snappy, {
            xOffset = value.translation.width
            degrees = Double(value.translation.width / 25)
        })
    }
    
    func onDragEnded(_ value: _ChangedGesture<DragGesture>.Value) {
        let width = value.translation.width
        if abs(width) <= abs(Contents.screenCutOff) {
            returnToCenter()
            return
        }
        
        if width >= SizeConstants.screenCutOff {
            swipeRight()
        } else {
            swipeLedft()
        }
    }
    
    func onReceiveSwipeAction(_ action: SwipeAction?) {
        guard let action else { return }
        
        let topCard = viewModel.cardModels.last
        if topCard == cardModel {
            switch action {
            case .reject:
                swipeLedft()
            case .like:
                swipeRight()
            }
        }
    }
}

#Preview {
    CardView(cardModel: CardModel(user: MockData.users[0]), viewModel: CardViewModel(service: CardService()))
}
