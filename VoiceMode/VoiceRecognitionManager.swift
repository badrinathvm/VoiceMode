//
//  VoiceRecognitionManager.swift
//  VoiceMode
//
//  Created by Rani Badri on 10/4/25.
//

import Foundation
import AVFoundation
import Speech
import Combine

class VoiceRecognitionManager: ObservableObject {
    @Published var recognizedText = ""
    @Published var isRecording = false

    private let speechSynthesizer = AVSpeechSynthesizer()
    private let audioEngine = AVAudioEngine()
    private let speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private var silenceTimer: Timer?
    private let silenceThreshold: TimeInterval = 3.0
    private var hasResponded = false

    func requestPermissionAndStartRecording() {
        SFSpeechRecognizer.requestAuthorization { [weak self] authStatus in
            DispatchQueue.main.async {
                if authStatus == .authorized {
                    self?.startRecording()
                }
            }
        }
    }

    func startRecording() {
        guard !isRecording else { return }

        recognitionTask?.cancel()
        recognitionTask = nil
        hasResponded = false

        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
        } catch {
            print("Audio session error: \(error)")
            return
        }

        recognitionRequest = SFSpeechAudioBufferRecognitionRequest()

        let inputNode = audioEngine.inputNode
        guard let recognitionRequest = recognitionRequest else {
            return
        }

        recognitionRequest.shouldReportPartialResults = true

        recognitionTask = speechRecognizer?.recognitionTask(with: recognitionRequest) { [weak self] result, error in
            guard let self = self else { return }

            if let result = result {
                DispatchQueue.main.async {
                    self.recognizedText = result.bestTranscription.formattedString
                    print(self.recognizedText)
                }

                // Reset the silence timer every time we get new speech input
                self.resetSilenceTimer()

                // If the user stops speaking, speak back the recognized text
                if result.isFinal {
                    self.handleFinalResult()
                }
            }

            if error != nil {
                self.stopRecording()
            }
        }

        let recordingFormat = inputNode.outputFormat(forBus: 0)
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { [weak self] buffer, _ in
            self?.recognitionRequest?.append(buffer)
        }

        audioEngine.prepare()
        do {
            try audioEngine.start()
            isRecording = true
        } catch {
            print("Audio engine error: \(error)")
        }
    }

    func stopRecording() {
        silenceTimer?.invalidate()
        silenceTimer = nil
        audioEngine.stop()
        audioEngine.inputNode.removeTap(onBus: 0)
        recognitionRequest?.endAudio()
        recognitionTask?.cancel()
        recognitionTask = nil
        isRecording = false
    }

    private func resetSilenceTimer() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.silenceTimer?.invalidate()
            self.silenceTimer = Timer.scheduledTimer(withTimeInterval: self.silenceThreshold, repeats: false) { [weak self] _ in
                DispatchQueue.main.async {
                    self?.handleSilenceDetected()
                }
            }
        }
    }

    private func handleSilenceDetected() {
        // 3 seconds of silence detected, treat as final result
        guard !hasResponded else {
            print("Already responded, skipping")
            return
        }
        print("Silence detected, handling final result")
        handleFinalResult()
    }

    private func handleFinalResult() {
        guard !hasResponded else {
            print("Already responded in handleFinalResult, skipping")
            return
        }
        print("Handling final result")
        hasResponded = true

        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.silenceTimer?.invalidate()
            self.silenceTimer = nil
        }

        speakRecognizedText()
        stopRecording()

        // Restart recording after speaking
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//            self.startRecording()
//        }
    }

    private func speakRecognizedText() {
        guard !recognizedText.isEmpty else { return }
        let utterance = AVSpeechUtterance(string: "Weather in San Francisco is 11 F")
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        utterance.rate = 0.5
        speechSynthesizer.speak(utterance)
    }
}
