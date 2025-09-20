//
//  BindingExample.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/24.
//

import SwiftUI

struct PlayerView2: View {
    let episode: String
    @State private var isPlaying: Bool = false

    var body: some View {
        VStack {
            Text(episode)

            PlayButton(isPlaying: $isPlaying)
        }
    }
}

struct PlayButton: View {
    @Binding var isPlaying: Bool

    var body: some View {
        Button(action: {
            self.isPlaying.toggle()
        }) {
            Image(systemName: isPlaying ? "pause.circle" : "play.circle")
        }
    }
}

#Preview {
    PlayerView2(episode: "Episode 1")
}
