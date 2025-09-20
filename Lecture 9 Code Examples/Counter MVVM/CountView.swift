//
//  CountView.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/24.
//

import SwiftUI

struct CounterView: View {
    @StateObject var viewModel = CounterViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text("Count: \(viewModel.counter.value)")
                .font(.largeTitle)

            Button("Increment") {
                viewModel.increment()
            }

            Button("Decrement") {
                viewModel.decrement()
            }
            .padding()
        }
    }
}

#Preview {
    CounterView(viewModel: CounterViewModel())
}



