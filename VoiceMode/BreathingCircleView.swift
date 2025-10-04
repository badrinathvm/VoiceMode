//
//  BreathingCircleView.swift
//  VoiceMode
//
//  Created by Rani Badri on 10/4/25.
//

import SwiftUI
import AVFoundation

struct BreathingCircleView: View {
    @State private var scale: CGFloat = 0.8
    @State private var rotation: Double = 0
    @StateObject private var voiceManager = VoiceRecognitionManager()

    var body: some View {
        Circle()
            .stroke(
                AngularGradient(
                    gradient: Gradient(colors: [
                        Color.blue,
                        Color.cyan,
                        Color.green,
                        Color.cyan,
                        Color.blue
                    ]),
                    center: .center,
                    startAngle: .degrees(rotation),
                    endAngle: .degrees(rotation + 360)
                ),
                lineWidth: 15
            )
            .frame(width: 250, height: 250)
            .scaleEffect(scale)
            .onAppear {
                // Single breathing effect
                withAnimation(
                    Animation.easeInOut(duration: 2.0)
                ) {
                    scale = 1.0
                }

                // Request speech recognition permission and start recording
                voiceManager.requestPermissionAndStartRecording()

                // Start gradient rotation after breathing completes
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    let randomDirection = Bool.random() ? 360.0 : -360.0
                    withAnimation(
                        Animation.linear(duration: Double.random(in: 2.0...5.0))
                            .repeatForever(autoreverses: false)
                    ) {
                        rotation = randomDirection
                    }
                }
            }
            .onDisappear {
                voiceManager.stopRecording()
            }
    }
}

#Preview {
    BreathingCircleView()
}
