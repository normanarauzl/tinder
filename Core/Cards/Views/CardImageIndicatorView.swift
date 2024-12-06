//
//  CardImageIndicatorView.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import SwiftUI

struct CardImageIndicatorView: View {
    let currentIndexImage: Int
    let imageCount: Int
    
    var body: some View {
        HStack {
            ForEach(0 ..< imageCount, id: \.self) { index in
                Capsule()
                    .foregroundStyle(currentIndexImage == index ? .white : .gray)
                    .frame(width: imageIndicatorWidth, height: 4)
                    .padding(.top, 8)
            }
        }
    }
}


extension CardImageIndicatorView {
    var imageIndicatorWidth: CGFloat {
        SizeConstants.cardWidth / CGFloat(imageCount) - 30
    }
    
}

#Preview {
    CardImageIndicatorView(currentIndexImage: 1, imageCount: 3)
        .preferredColorScheme(.dark)
}
