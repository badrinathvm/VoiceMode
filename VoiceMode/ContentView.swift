//
//  ContentView.swift
//  VoiceMode
//
//  Created by Rani Badri on 10/4/25.
//

import SwiftUI

struct ContentView: View {
    @State private var isMuted = false

    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()

            VStack {
                Spacer()

                BreathingCircleView()

                Spacer()

                HStack {
                    Button(action: {
                        isMuted.toggle()
                    }) {
                        Image(systemName: isMuted ? "mic.slash" : "mic")
                            .font(.system(size: 30))
                            .foregroundColor(isMuted ? .red : .gray)
                            .frame(width: 60, height: 60)
                            .clipShape(Circle())
                    }

                    Spacer()

                    Button(action: {
                        // Close action
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 30))
                            .foregroundColor(.gray)
                            .frame(width: 60, height: 60)
                            .background(Color.gray.opacity(0.2))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
            }
        }
    }
}

#Preview {
    ContentView()
}
