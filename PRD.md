## Problem Statement

People who spend significant time in front of screens often experience digital eye strain, dryness, and fatigue. Maintaining eye health requires regular breaks and specific exercises, but users frequently forget to perform them or lack guidance on how to do them effectively.

## Solution

Syclops is a Mac application designed to proactively improve eye health through guided exercises and timely reminders. The app notifies users to take breaks and guides them through specific, animated eye exercises including Smooth Pursuit, Figure 8, and Blink Training. With integrated timers, animations, and audio directions, Syclops provides a structured and engaging way to reduce eye strain and track long-term health progress.

## User Stories

1. As a heavy computer user, I want to receive notifications to take eye breaks, so that I don't forget to care for my eye health during busy work sessions.
2. As a user, I want to see an animated dot tracing an ellipse (Smooth Pursuit), so that I can exercise my eye tracking muscles effectively.
3. As a user, I want to see an animated dot following a figure-8 path, so that I can improve my eyes' range of motion and coordination.
4. As a user, I want an animated eye to guide me through slow, intentional blinks (Blink Training), so that I can properly re-moisturize my eyes.
5. As a user, I want to hear audio directions during exercises, so that I can follow the routine without needing to focus intensely on reading instructions.
6. As a user, I want a timer to be displayed during each exercise, so that I know exactly how much longer I need to perform the activity.
7. As a user, I want to track my exercise completion history, so that I can stay motivated and see my progress over time.
8. As a user, I want to customize the frequency of my eye break notifications, so that the app fits into my specific workflow.
9. As a user, I want to be able to skip or snooze an exercise notification if I am in a meeting or deep focus task.
10. As a user, I want the exercise animations to be smooth and non-jarring, so that they don't cause further eye strain.
11. As a user, I want to see a summary of my weekly eye health activity, so that I can understand my consistency.

## Implementation Decisions

- **Prioritized Modules**: The initial implementation will focus heavily on the **Exercise Engine**, **Animation System**, and **Notification Manager** to ensure the core loop is functional and high-quality.
- **Exercise Engine**: This module will encapsulate the state (active, paused, completed), timing logic, and step-by-step sequencing for all exercise types. It will provide a clean interface for the UI to consume.
- **Animation System**: Will utilize native macOS animation frameworks (e.g., Core Animation or SwiftUI Animations) to ensure high-performance, smooth 60fps rendering of the tracking dots and blink guides.
- **Notification Manager**: Will leverage the macOS User Notifications framework to deliver reliable alerts. It will handle the logic for scheduling recurring reminders based on user settings.
- **Audio Engine**: A dedicated module for managing audio playback, providing clear vocal cues or rhythmic sounds to accompany the visual exercises.
- **Progress Tracker**: A persistence layer (likely using Core Data or a simple local JSON store) to record timestamps and durations of completed exercises.
- **Main UI Application**: A SwiftUI-based Mac app that sits in the menu bar or dock, providing easy access to exercise starts, settings, and progress visualizations.

## Testing Decisions

- **Quality Standard**: Tests will focus on external behavior and contract fulfillment rather than internal implementation.
- **Exercise Engine**: Will be extensively unit tested for correct state transitions and timer accuracy across various exercise configurations.
- **Notification Manager**: Will be tested to ensure correct scheduling logic and handling of "snooze/skip" actions.
- **Progress Tracker**: Will be tested for data integrity, ensuring completion records are correctly saved and retrieved.
- **Animation Validation**: While difficult to unit test, animations will be verified through UI automation or manual visual inspection to ensure smoothness and path accuracy (e.g., verifying the ellipse and figure-8 coordinates).

## Out of Scope

- Mobile app version (iOS/Android).
- Syncing progress data across multiple devices.
- Integration with external health platforms (like Apple Health) in the initial version.
- Advanced "eye tracking" using the webcam to verify user compliance.

## Further Notes

- The app should prioritize "Low Friction" — it should be as easy as possible for a user to start an exercise the moment a notification appears.
- Aesthetic design should be calming and professional, following macOS design guidelines (Human Interface Guidelines).
