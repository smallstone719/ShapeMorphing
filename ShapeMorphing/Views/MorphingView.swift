//
//  MorphingView.swift
//  ShapeMorphing
//
//  Created by Nguyen Trong Thach on 25/5/26.
//

import SwiftUI

struct MorphingView<From: View, To: View>: View {
    var blurRadius: CGFloat
    var toggle: Bool
    @ViewBuilder var from: From
    @ViewBuilder var to: To
    
    var body: some View {
        ZStack {
            if !toggle {
                from
                    .contentTransition(.identity)
                    .transition(.opacity)
            }
            
            if toggle {
                to
                    .contentTransition(.identity)
                    .transition(.opacity)
            }
            
            
        }
        .modifier(
            MorphingModifier(progress: toggle ? 1 : 0, blueRadius: blurRadius)
            
        )
    }
}

@Animatable
fileprivate struct MorphingModifier: ViewModifier {
    var progress: CGFloat
    @AnimatableIgnored var blueRadius: CGFloat
    func body(content: Content) -> some View {
        content
            .compositingGroup()
            .blur(radius: blueProgress * blueRadius)
            .visualEffect { content, proxy in
                content
                    .layerEffect(
                        ShaderLibrary.alphaThreshold(),
                        maxSampleOffset: proxy.size)
            }
    }
    
    private var blueProgress: CGFloat {
        return progress > 0.5 ? abs(1 - progress): progress
    }
    
   
}

#Preview {
    ContentView()
}
