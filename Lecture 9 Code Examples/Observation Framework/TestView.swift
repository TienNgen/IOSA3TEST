//
//  TestView.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/25.
//

import SwiftUI

// After
@Observable
class MyCounter {
    var count = 0
    var text = "Initial Text"
}

struct TestView: View {
    @State var counter = MyCounter()

    var body: some View {
        VStack {
            Text("Count: \(counter.count)")
                .padding()
            Text("Text: \(counter.text)")
                .padding()

            Button(action: {
                counter.count += 1
                counter.text = "Updated Text"
            }) {
                Text("Increment and Update Text")
            }
        }
    }
}


#Preview {
    TestView()
}
