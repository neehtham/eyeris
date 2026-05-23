//
//  ExerciseEngine.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import Foundation
import Combine

enum ExerciseState {
    case idle
    case active
    case paused
    case completed
}

class ExerciseEngine: ObservableObject {
    @Published var state: ExerciseState = .idle
    @Published var currentExercise: Exercise?
    @Published var timeRemaining: TimeInterval = 0
    @Published var progress: Double = 0 // 0 to 1
    
    private var timer: AnyCancellable?
    private let progressTracker: ProgressTracker
    
    init(progressTracker: ProgressTracker) {
        self.progressTracker = progressTracker
    }
    
    func startExercise(_ type: ExerciseType, duration: TimeInterval = 60) {
        let exercise = Exercise(type: type, duration: duration, instructions: [])
        self.currentExercise = exercise
        self.timeRemaining = duration
        self.progress = 0
        self.state = .active

        AudioEngine.shared.playStartSound()
        AudioEngine.shared.speak("Starting \(type.rawValue). \(type.description)")
        startTimer()
    }

    func pauseExercise() {
        state = .paused
        timer?.cancel()
    }

    func resumeExercise() {
        state = .active
        AudioEngine.shared.playTickSound()
        startTimer()
    }
    
    func stopExercise() {
        state = .idle
        timer?.cancel()
        currentExercise = nil
        timeRemaining = 0
    }
    
    private func startTimer() {
        timer?.cancel()
        timer = Timer.publish(every: 0.1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }
    
    private func tick() {
        guard state == .active, timeRemaining > 0 else { return }
        
        let previousTime = timeRemaining
        timeRemaining -= 0.1
        
        if let total = currentExercise?.duration {
            progress = (total - timeRemaining) / total
            
            // Halfway announcement
            if previousTime > total / 2 && timeRemaining <= total / 2 {
                AudioEngine.shared.speak("Halfway there. Keep going.")
            }
        }
        
        if timeRemaining <= 0 {
            completeExercise()
        }
    }
    
    private func completeExercise() {
        state = .completed
        timer?.cancel()
        
        AudioEngine.shared.playCompletionSound()
        
        if let exercise = currentExercise {
            let record = ExerciseRecord(type: exercise.type, duration: exercise.duration)
            progressTracker.saveRecord(record)
        }
        
        timeRemaining = 0
        progress = 1.0
    }
}
