//
//  RatingsView.swift
//  projectPractive
//
//  Created by Tien Nguyen  on 18/9/25.
//

import SwiftUI

struct RatingsView: View {
    var rating: Int
    var body: some View {
        HStack{
            ForEach(1...6, id: \.self) { circle in
            Image(systemName: circle <= self.rating ? "fork.knife.circle.fill" : "circle")
            }
        }
        .background(.blue)
        
    }

}

#Preview {
    RatingsView(rating: 5)
}
