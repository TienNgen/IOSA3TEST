//
//  PodcastAppExample .swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/24.
//

import SwiftUI

struct PlayerView: View {
    let episode: String
    @State private var isPlaying: Bool = false

    var body: some View {
        VStack {
            Text(episode)
            
            Button(action: {
                self.isPlaying.toggle()
            }) {
                Image(systemName: isPlaying ? "pause.circle" : "play.circle")
            }
        }
    }
}


#Preview {
    PlayerView(episode: "Episode 1")
}
