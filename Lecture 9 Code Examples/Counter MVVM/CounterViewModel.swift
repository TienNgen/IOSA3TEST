//
//  CounterViewModel.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/24.
//

import Foundation

class CounterViewModel: ObservableObject {
    @Published var counter = Counter(value: 0)

    func increment() {
        counter.value += 1
    }

    func decrement() {
        counter.value -= 1
    }
}
