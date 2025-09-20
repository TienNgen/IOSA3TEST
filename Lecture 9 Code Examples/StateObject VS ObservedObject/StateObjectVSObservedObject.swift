//
//  StateObjectVSObservedObject.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/24.
//

import SwiftUI

class StateObjectClass: ObservableObject {
    @Published var count = 0
}

struct CountViewState: View {
    @StateObject var state = StateObjectClass()
    var body: some View {
        VStack {
            Text("@StateObject's count: \(state.count)")
            Button("ADD 1") {
                state.count += 1
            }
        }
    }
}

struct CountViewObserved: View {
    @ObservedObject var state = StateObjectClass()
    var body: some View {
        VStack {
            Text("@ObservedObject's count: \(state.count)")
            Button("Add 1") {
                state.count += 1
            }
        }
    }
}

struct MyCounterView: View {
    @State private var count = 0
    var body: some View {
        VStack {
            Text("Refresh CounterView's count: \(count)")
            Button("Refresh") {
                count += 1
            }
            CountViewState()
                .padding()
            CountViewObserved()
                .padding()
        }
    }
}


#Preview {
    MyCounterView()
}
