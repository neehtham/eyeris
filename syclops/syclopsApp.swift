//
//  syclopsApp.swift
//  syclops
//
//  Created by Abdul Matheen on 23/05/2026.
//

import SwiftUI
import Combine

@main
struct syclopsApp: App {
    @StateObject private var progressTracker = ProgressTracker()
    @StateObject private var engine: ExerciseEngine
    
    init() {
        let tracker = ProgressTracker()
        _progressTracker = StateObject(wrappedValue: tracker)
        _engine = StateObject(wrappedValue: ExerciseEngine(progressTracker: tracker))
        
        NotificationManager.shared.requestPermission()
        NotificationManager.shared.scheduleBreakReminder()
    }
    
    var body: some Scene {
        WindowGroup {
            DashboardView(progressTracker: progressTracker, engine: engine)
                .frame(minWidth: 800, minHeight: 600)
                .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("StartDefaultExercise"))) { _ in
                    engine.startExercise(.smoothPursuit) // Default exercise
                    openMainWindow()
                }
        }
        .windowStyle(.hiddenTitleBar)
        
        MenuBarExtra("Syclops", systemImage: "eye.circle") {
            VStack(spacing: 12) {
                Text("Syclops")
                    .font(.headline)
                
                Divider()
                
                Button("Smooth Pursuit") {
                    engine.startExercise(.smoothPursuit)
                    openMainWindow()
                }
                Button("Figure 8") {
                    engine.startExercise(.figure8)
                    openMainWindow()
                }
                Button("Blink Training") {
                    engine.startExercise(.blinkTraining)
                    openMainWindow()
                }
                
                Divider()
                
                Button("Quit Syclops") {
                    NSApplication.shared.terminate(nil)
                }
                .keyboardShortcut("q")
            }
        }
    }
    
    private func openMainWindow() {
        if let window = NSApplication.shared.windows.first {
            window.makeKeyAndOrderFront(nil)
            NSApp.activate(ignoringOtherApps: true)
        }
    }
}
