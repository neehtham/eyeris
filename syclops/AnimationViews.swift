//
//  AnimationViews.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import SwiftUI
import Combine

struct SmoothPursuitView: View {
    @State private var angle: Double = 0
    let timer = Timer.publish(every: 0.016, on: .main, in: .common).autoconnect()
    
    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width * 0.8
            let height = geo.size.height * 0.6
            let centerX = geo.size.width / 2
            let centerY = geo.size.height / 2
            
            ZStack {
                // Path preview (optional, very subtle)
                Ellipse()
                    .stroke(Theme.primary.opacity(0.1), lineWidth: 2)
                    .frame(width: width, height: height)
                
                Circle()
                    .fill(Theme.primary)
                    .frame(width: 24, height: 24)
                    .offset(
                        x: (width / 2) * cos(angle),
                        y: (height / 2) * sin(angle)
                    )
                    .shadow(color: Theme.primary.opacity(0.3), radius: 8)
            }
            .position(x: centerX, y: centerY)
            .onReceive(timer) { _ in
                angle += 0.02
            }
        }
    }
}

struct Figure8View: View {
    @State private var t: Double = 0
    let timer = Timer.publish(every: 0.016, on: .main, in: .common).autoconnect()
    
    var body: some View {
        GeometryReader { geo in
            let scale = geo.size.width * 0.4
            let centerX = geo.size.width / 2
            let centerY = geo.size.height / 2
            
            ZStack {
                // Lemniscate of Bernoulli: x = a*cos(t)/(1+sin^2(t)), y = a*sin(t)*cos(t)/(1+sin^2(t))
                Circle()
                    .fill(Theme.primary)
                    .frame(width: 24, height: 24)
                    .offset(
                        x: (scale * cos(t)) / (1 + pow(sin(t), 2)),
                        y: (scale * sin(t) * cos(t)) / (1 + pow(sin(t), 2))
                    )
                    .shadow(color: Theme.primary.opacity(0.3), radius: 8)
            }
            .position(x: centerX, y: centerY)
            .onReceive(timer) { _ in
                t += 0.03
            }
        }
    }
}

struct BlinkTrainingView: View {
    @State private var isBlinking = false
    let timer = Timer.publish(every: 4.0, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack(spacing: 40) {
            ZStack {
                Circle()
                    .stroke(Theme.primary.opacity(0.2), lineWidth: 4)
                    .frame(width: 200, height: 200)
                
                Circle()
                    .fill(Theme.primary)
                    .frame(width: isBlinking ? 0 : 160, height: isBlinking ? 0 : 160)
                    .opacity(isBlinking ? 0 : 1)
                    .animation(.easeInOut(duration: 0.5), value: isBlinking)
            }
            
            Text(isBlinking ? "Blink!" : "Focus")
                .font(.system(size: 24, weight: .medium, design: .rounded))
                .foregroundColor(Theme.onSurface)
                .animation(.none, value: isBlinking)
        }
        .onReceive(timer) { _ in
            triggerBlink()
        }
    }
    
    private func triggerBlink() {
        isBlinking = true
        AudioEngine.shared.playBlinkSound()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            isBlinking = false
        }
    }
}
