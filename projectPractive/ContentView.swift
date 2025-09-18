//
//  ContentView.swift
//  projectPractive
//
//  Created by Tien Nguyen  on 18/9/25.
//

import SwiftUI

struct ContentView: View {
    var order:[Int] = [1,2,3,4,7]
    @State private var showOrder:Bool = false
    var body: some View {
        VStack {
            HeaderView()
                .shadow(radius: 23)
            Button{
                showOrder.toggle()
            } label: {
                Image(systemName: showOrder ? "cart" : "menucard")
                    .font(.title2)
            }
            .foregroundStyle(.white)
            if showOrder
            {
                OrderView(order: order)
                    .cornerRadius(10)
            }
            else
            {
                MenuItemView()
                    .padding(5)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 10))
                MenuView()
            }
            Spacer()
        }
        .padding()
        .background(.linearGradient(colors:[.cyan, Color("darkBlue"), Color("Sky"), .white], startPoint:.topLeading, endPoint:.bottom))
    }
}

#Preview {
    ContentView()
}



