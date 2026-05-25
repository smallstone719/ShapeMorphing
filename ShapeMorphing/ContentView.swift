//
//  ContentView.swift
//  ShapeMorphing
//  https://www.youtube.com/watch?v=0f6-oc_mH5
//  Created by Nguyen Trong Thach on 25/5/26.
//

import SwiftUI

struct ContentView: View {
    @State private var toggle: Bool = false
    @State private var currentSymbolImage: String = "suit.heart.fill"
    @State private var nextSymbolImage: String = "suit.heart.fill"
    var body: some View {
        VStack {
            MorphingView(blurRadius: 40, toggle: toggle) {
                Image(systemName: currentSymbolImage)
                    .font(.system(size: 100))
            } to: {
                Image(systemName: nextSymbolImage)
                    .font(.system(size: 100))
            }
            .frame(height: 150)
            .frame(maxWidth: .infinity)

            LazyVGrid(columns: Array(repeating: GridItem(), count: 4)) {
                ForEach(symbols, id: \.self) { symbol in
                    Button {
                        withAnimation(.interpolatingSpring(duration: 0.68, bounce: 0, initialVelocity: 9)) {
                            if !toggle {
                                nextSymbolImage = symbol
                            } else {
                                currentSymbolImage = symbol
                            }
                            toggle.toggle()
                        }
                    } label: {
                        Image(systemName: symbol)
                            .font(.title3)
                            .frame(height: 45)
                            .foregroundStyle(Color.primary)
                            .frame(maxWidth: .infinity)
                            .background(.fill, in: .rect(cornerRadius: 10))
                            .contentShape(.rect)
                    }
                    .buttonStyle(.borderless)

                }
            }
            .padding(15)
        }
    }
    
    private var symbols: [String] {
        [
            "suit.heart.fill", "gamecontroller.fill", "bubble.left.and.bubble.right.fill", "person.2.fill", "video.fill", "moon.fill", "location.fill", "bookmark.fill","cloud.fill", "flame.fill"
        ]
    }
}

#Preview {
    ContentView()
}
