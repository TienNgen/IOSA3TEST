//
//  MySubView.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/24.
//

import SwiftUI

struct MySubView: View {
    @ObservedObject var model: DataModel

    var body: some View {
        VStack{
            Text(model.name)
            HStack {
                
                Toggle("Enabled", isOn: $model.isEnabled)
                Text(model.isEnabled ? "True" : "False")
            }.padding(30)
        }
    }
}



#Preview {
    MySubView(model: DataModel())
}
