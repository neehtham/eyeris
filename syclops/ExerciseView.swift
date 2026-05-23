//
//  ExerciseView.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import SwiftUI

struct ExerciseView: View {
    @ObservedObject var engine: ExerciseEngine
    var onDismiss: () -> Void
    
    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()
            
            VStack(spacing: Theme.Spacing.xxLarge) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(engine.currentExercise?.type.rawValue ?? "Exercise")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(Theme.onSurface)
                        
                        Text(engine.currentExercise?.type.description ?? "")
                            .font(.system(size: 16))
                            .foregroundColor(Theme.onSurface.opacity(0.7))
                    }
                    Spacer()
                    
                    Button(action: {
                        engine.stopExercise()
                        onDismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(Theme.onSurface.opacity(0.3))
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, Theme.Spacing.xxLarge)
                .padding(.top, Theme.Spacing.xxLarge)
                
                // Animation Area
                ZStack {
                    RoundedRectangle(cornerRadius: Theme.Radius.large)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
                    
                    if let type = engine.currentExercise?.type {
                        switch type {
                        case .smoothPursuit:
                            SmoothPursuitView()
                        case .figure8:
                            Figure8View()
                        case .blinkTraining:
                            BlinkTrainingView()
                        }
                    }
                }
                .padding(.horizontal, Theme.Spacing.xxLarge)
                .frame(maxHeight: .infinity)
                
                // Footer Controls
                VStack(spacing: Theme.Spacing.medium) {
                    // Progress Bar
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(Theme.primary.opacity(0.1))
                                .frame(height: 8)
                            
                            Capsule()
                                .fill(Theme.primary)
                                .frame(width: geo.size.width * engine.progress, height: 8)
                        }
                    }
                    .frame(height: 8)
                    .padding(.horizontal, Theme.Spacing.xxLarge)
                    
                    HStack(spacing: Theme.Spacing.large) {
                        Text(formatTime(engine.timeRemaining))
                            .font(.system(size: 24).monospacedDigit())
                            .foregroundColor(Theme.onSurface)
                        
                        Spacer()
                        
                        Button(action: {
                            if engine.state == .active {
                                engine.pauseExercise()
                            } else {
                                engine.resumeExercise()
                            }
                        }) {
                            Text(engine.state == .active ? "Pause" : "Resume")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 12)
                                .background(Theme.primary)
                                .cornerRadius(Theme.Radius.default)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, Theme.Spacing.xxLarge)
                }
                .padding(.bottom, Theme.Spacing.xxLarge)
            }
        }
        .frame(minWidth: 600, minHeight: 450)
        .overlay {
            if engine.state == .completed {
                CompletionOverlay {
                    onDismiss()
                }
            }
        }
    }
    
    private func formatTime(_ time: TimeInterval) -> String {
        let mins = Int(time) / 60
        let secs = Int(time) % 60
        return String(format: "%02d:%02d", mins, secs)
    }
}

struct CompletionOverlay: View {
    var onDone: () -> Void
    
    var body: some View {
        ZStack {
            Color.white.opacity(0.9)
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(Theme.primary)
                
                Text("Well Done!")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(Theme.onSurface)
                
                Text("Your eyes thank you.")
                    .font(.system(size: 18))
                    .foregroundColor(Theme.onSurface.opacity(0.7))
                
                Button(action: onDone) {
                    Text("Return to Dashboard")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 16)
                        .background(Theme.primary)
                        .cornerRadius(Theme.Radius.default)
                }
                .buttonStyle(.plain)
            }
        }
    }
}
