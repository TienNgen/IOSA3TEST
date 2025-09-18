//
//  SwiftUIView.swift
//  projectPractive
//
//  Created by Tien Nguyen  on 18/9/25.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
        ScrollView{
            ForEach(1...25,id:\.self){ item in
                MenuRowView(item: item)
            }
        }
    }
}

#Preview {
    MenuView()
}
