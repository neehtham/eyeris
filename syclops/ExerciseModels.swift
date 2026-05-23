//
//  ExerciseModels.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import Foundation

enum ExerciseType: String, Codable, CaseIterable, Identifiable {
    case smoothPursuit = "Smooth Pursuit"
    case figure8 = "Figure 8"
    case blinkTraining = "Blink Training"
    
    var id: String { self.rawValue }
    
    var description: String {
        switch self {
        case .smoothPursuit:
            return "Follow the moving dot with your eyes as it traces an ellipse."
        case .figure8:
            return "Track the dot as it follows a figure-8 path to improve coordination."
        case .blinkTraining:
            return "Follow the guide for slow, intentional blinks to re-moisturize your eyes."
        }
    }
}

struct Exercise: Identifiable {
    let id = UUID()
    let type: ExerciseType
    let duration: TimeInterval
    let instructions: [String]
}

struct ExerciseRecord: Identifiable, Codable {
    let id: UUID
    let type: ExerciseType
    let date: Date
    let duration: TimeInterval
    
    init(id: UUID = UUID(), type: ExerciseType, date: Date = Date(), duration: TimeInterval) {
        self.id = id
        self.type = type
        self.date = date
        self.duration = duration
    }
}
