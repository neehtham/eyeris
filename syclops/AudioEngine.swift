//
//  AudioEngine.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import Foundation
import AppKit
import AVFoundation

class AudioEngine {
    static let shared = AudioEngine()
    private let synthesizer = AVSpeechSynthesizer()

    private init() {}

    func speak(_ text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        utterance.rate = 0.5
        synthesizer.speak(utterance)
    }

    func playStartSound() {
        NSSound(named: "Glass")?.play()
    }

    func playCompletionSound() {
        NSSound(named: "Blow")?.play()
    }

    func playTickSound() {
        NSSound(named: "Tink")?.play()
    }

    func playBlinkSound() {
        NSSound(named: "Morse")?.play()
    }
}
