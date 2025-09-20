//
//  MyView.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/24.
//

import SwiftUI

struct MyView: View {
    @StateObject private var model = DataModel()

    var body: some View {
        Text(model.name)
        MySubView(model: model)
    }
}

#Preview {
    MyView()
}
