//
//  ImageScrollingOverlay.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 9/11/24.
//

import SwiftUI

struct ImageScrollingOverlay: View {
    
    @Binding var currentImageIndex: Int
    let imageCount: Int
    
    var body: some View {
        HStack {
            Rectangle()
                .onTapGesture {
                    updateImageIndex(increment: false)
                    debugPrint("prev")
                }
            
            Rectangle()
                .onTapGesture {
                    updateImageIndex(increment: true)
                    debugPrint("next")
                }
        }
        .foregroundStyle(.white.opacity(0.01))
    }
}

private extension ImageScrollingOverlay {
    func updateImageIndex(increment: Bool) {
        
        if increment {
            guard currentImageIndex < imageCount - 1 else { return }
            currentImageIndex += 1
        } else {
            guard currentImageIndex > 0 else { return }
            currentImageIndex -= 1
        }
    }
}

#Preview {
    ImageScrollingOverlay(currentImageIndex: .constant(1), imageCount: 3)
}
