//
//  HeaderView.swift
//  SwiftUITodoApp
//
//  Created by Sundara Aadithyan D on 10/07/25.
//

import SwiftUI

struct HeaderView: View {
    
    private let title: String
    private let subtitle: String
    private let angle: Double
    private let background: Color
    
    init(title: String, subtitle: String, angle: Double, background: Color) {
        self.title = title
        self.subtitle = subtitle
        self.angle = angle
        self.background = background
    }
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 0)
                .foregroundStyle(background)
                .clipShape(
                    UnevenRoundedRectangle(cornerRadii: RectangleCornerRadii.init(bottomLeading: 10, bottomTrailing: 10))
                )
            
            VStack {
                Text(title)
                    .font(.system(size: 50))
                    .foregroundStyle(Color.white)
                    .bold()
                
                Text(subtitle)
                    .font(.system(size: 30))
                    .foregroundStyle(Color.white)
                    .bold()
            }
            .padding(.top, 80)
            
        }
        .frame(/*width: UIScreen.main.bounds.width * 3, */height: 300)
        .offset(y: -150)
    }
}

#Preview {
    HeaderView(title: "Title", subtitle: "subtitle", angle: 15, background: .pink)
}
