//
//  ProgressTracker.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import Foundation
import Combine

class ProgressTracker: ObservableObject {
    @Published var records: [ExerciseRecord] = []
    
    private let storageKey = "syclops_exercise_records"
    
    init() {
        loadRecords()
    }
    
    func saveRecord(_ record: ExerciseRecord) {
        records.append(record)
        persistRecords()
    }
    
    func getWeeklySummary() -> [ExerciseType: Int] {
        let calendar = Calendar.current
        let oneWeekAgo = calendar.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        
        let weeklyRecords = records.filter { $0.date >= oneWeekAgo }
        
        var summary: [ExerciseType: Int] = [:]
        for type in ExerciseType.allCases {
            summary[type] = weeklyRecords.filter { $0.type == type }.count
        }
        return summary
    }
    
    private func loadRecords() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([ExerciseRecord].self, from: data) else {
            self.records = []
            return
        }
        self.records = decoded
    }
    
    private func persistRecords() {
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
}
