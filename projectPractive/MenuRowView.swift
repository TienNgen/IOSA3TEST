//
//  MenuRowView.swift
//  projectPractive
//
//  Created by Tien Nguyen  on 18/9/25.
//

import SwiftUI

struct MenuRowView: View {
    var item:Int
    var body: some View {
        HStack(alignment: .top, spacing: 15){
            Image(systemName: "\(item).circle.fill")
                .font(.largeTitle)
            Image("images")
                .resizable()
                .frame(width: 100, height: 70)
                .clipShape(Circle())
                .padding(.trailing, -20)
                .padding(.leading, -25)
            VStack(alignment: .leading) {
                Text("Pizza1")
                    .font(.title)
                RatingsView(rating: 4)
            }
            Spacer()
        }
    }
}

#Preview {
    MenuRowView(item: 1)
}
