//
//  NotificationManager.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import Foundation
import UserNotifications

class NotificationManager: NSObject, UNUserNotificationCenterDelegate {
    static let shared = NotificationManager()
    
    private override init() {
        super.init()
        UNUserNotificationCenter.current().delegate = self
    }
    
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                self.setupCategories()
                print("Notification permission granted.")
            } else if let error = error {
                print("Notification permission error: \(error.localizedDescription)")
            }
        }
    }
    
    private func setupCategories() {
        let startAction = UNNotificationAction(identifier: "START_ACTION", title: "Start Exercise", options: [.foreground])
        let snoozeAction = UNNotificationAction(identifier: "SNOOZE_ACTION", title: "Snooze (5m)", options: [])
        
        let category = UNNotificationCategory(identifier: "EYE_BREAK", actions: [startAction, snoozeAction], intentIdentifiers: [], options: [])
        UNUserNotificationCenter.current().setNotificationCategories([category])
    }
    
    func scheduleBreakReminder(interval: TimeInterval = 1200) { // 20 minutes default
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        
        let content = UNMutableNotificationContent()
        content.title = "Time for an Eye Break"
        content.body = "Take a moment to relax your eyes with a quick exercise."
        content.sound = .default
        content.categoryIdentifier = "EYE_BREAK"
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: interval, repeats: true)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    // Handle notification when app is in foreground
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.banner, .sound])
    }
    
    // Handle notification actions
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        if response.actionIdentifier == "START_ACTION" {
            // Trigger start exercise in app
            NotificationCenter.default.post(name: NSNotification.Name("StartDefaultExercise"), object: nil)
        } else if response.actionIdentifier == "SNOOZE_ACTION" {
            scheduleBreakReminder(interval: 300) // 5 minutes
        }
        completionHandler()
    }
}
