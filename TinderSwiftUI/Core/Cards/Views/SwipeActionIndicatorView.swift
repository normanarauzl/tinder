//
//  SwipeActionIndicatorView.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 8/11/24.
//

import SwiftUI

private enum SwipeIndicatorAlignment {
    case left, right
}

struct SwipeActionIndicatorView: View {
    
    @Binding var xOffSet: CGFloat
    let screenCutOff: CGFloat
    
    var body: some View {
        HStack {
            textLayer("LIKE", alignment: .left)
            
            Spacer()
            
            textLayer("NOPE", alignment: .right)
        }
        .padding(40)
    }
    
    private func textLayer(_ value: String,
                           rotation: Double = 45,
                           alignment: SwipeIndicatorAlignment) -> some View {
        
        let color: Color = alignment == .left ? .green : .red
        let multiplier: Double = alignment == .left ? 1 : -1
        let opacity = Double(xOffSet / screenCutOff) * multiplier
        let degrees: Double = rotation * multiplier
        
        return Text(value)
            .font(.title)
            .fontWeight(.heavy)
            .foregroundStyle(color)
            .overlay {
                RoundedRectangle(cornerRadius: 4)
                    .stroke(color, lineWidth: 2)
                    .frame(width: 100, height: 48)
            }
            .rotationEffect(.degrees(degrees))
            .opacity(opacity)
    }
    
}

#Preview {
    SwipeActionIndicatorView(xOffSet: .constant(20), screenCutOff: 500 )
}
