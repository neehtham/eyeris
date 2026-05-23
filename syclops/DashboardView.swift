//
//  DashboardView.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import SwiftUI

struct DashboardView: View {
    @ObservedObject var progressTracker: ProgressTracker
    @ObservedObject var engine: ExerciseEngine
    @State private var showingExercise = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.Spacing.xxLarge) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Syclops")
                            .font(.system(size: 40, weight: .bold))
                            .foregroundColor(Theme.onSurface)
                        Text("Your visual sanctuary.")
                            .font(.system(size: 18))
                            .foregroundColor(Theme.onSurface.opacity(0.6))
                    }
                    Spacer()
                    
                    // Logo
                    Image("Logo")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 80, height: 80)
                        .cornerRadius(Theme.Radius.medium)
                }
                .padding(.top, Theme.Spacing.xxLarge)
                
                // Weekly Summary
                VStack(alignment: .leading, spacing: Theme.Spacing.medium) {
                    Text("This Week")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(Theme.onSurface)
                    
                    let weeklyRecords = progressTracker.records.filter { 
                        $0.date >= Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
                    }
                    
                    HStack(spacing: Theme.Spacing.medium) {
                        SummaryCard(title: "Exercises", value: "\(weeklyRecords.count)", icon: "checkmark.seal.fill")
                        SummaryCard(title: "Time", value: formatDuration(weeklyRecords.reduce(0) { $0 + $1.duration }), icon: "clock.fill")
                    }
                }
                
                // Exercise List
                VStack(alignment: .leading, spacing: Theme.Spacing.medium) {
                    Text("Quick Start")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(Theme.onSurface)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: Theme.Spacing.medium) {
                        ForEach(ExerciseType.allCases) { type in
                            ExerciseCard(type: type) {
                                engine.startExercise(type)
                                showingExercise = true
                            }
                        }
                    }
                }
            }
            .padding(Theme.Spacing.xxLarge)
        }
        .background(Theme.background)
        .sheet(isPresented: $showingExercise) {
            ExerciseView(engine: engine) {
                showingExercise = false
            }
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let mins = Int(duration) / 60
        return "\(mins)m"
    }
}

struct SummaryCard: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(Theme.primary)
                .font(.system(size: 20))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(Theme.onSurface)
                Text(title)
                    .font(.system(size: 14))
                    .foregroundColor(Theme.onSurface.opacity(0.6))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.Spacing.large)
        .background(Color.white)
        .cornerRadius(Theme.Radius.medium)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct ExerciseCard: View {
    let type: ExerciseType
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Circle()
                        .fill(Theme.primary.opacity(0.1))
                        .frame(width: 40, height: 40)
                        .overlay(
                            Image(systemName: iconName(for: type))
                                .foregroundColor(Theme.primary)
                        )
                    Spacer()
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(type.rawValue)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.onSurface)
                    Text(type.description)
                        .font(.system(size: 13))
                        .foregroundColor(Theme.onSurface.opacity(0.6))
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }
            }
            .padding(Theme.Spacing.large)
            .background(Color.white)
            .cornerRadius(Theme.Radius.medium)
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        }
        .buttonStyle(.plain)
    }
    
    private func iconName(for type: ExerciseType) -> String {
        switch type {
        case .smoothPursuit: return "eye"
        case .figure8: return "infinity"
        case .blinkTraining: return "eye.slash"
        }
    }
}
