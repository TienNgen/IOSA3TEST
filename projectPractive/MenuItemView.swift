//
//  MenuItemView.swift
//  projectPractive
//
//  Created by Tien Nguyen  on 18/9/25.
//

import SwiftUI

struct MenuItemView: View {
    @State var addedItem:Bool = false
    var body: some View {
        VStack {
            VStack (alignment: .leading){
                HStack {
                    Text("Black Box ")
                        .font(.title)
                        .fontWeight(.semibold)
                    //   .foregroundColor(Color("darkBlue"))
                        .foregroundStyle(.ultraThickMaterial)
                        .padding(.leading)

                    
                    Image(systemName: "rectangle.fill")
                        .resizable()
                        .scaledToFit()
                        .padding([.top,.bottom],5)
                        .cornerRadius(100)
                }
                .background(.linearGradient(colors: [Color("darkBlue"), Color("Sky").opacity(0.1)], startPoint: .leading, endPoint: .trailing), in: Capsule())
                .shadow(color:.teal,radius: 8,x:8,y:8)

                ScrollView{
                    Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent fringilla ultrices elit nec finibus. Mauris egestas luctus purus. Pellentesque lacinia nisi ac risus blandit aliquet. Cras vestibulum, leo sed porttitor laoreet, lectus metus vulputate enim, non mattis risus odio nec lorem. Donec blandit, lorem sollicitudin mollis molestie, dolor lectus accumsan lectus, quis luctus felis ante ut diam. Ut imperdiet orci nec sapien luctus, quis tincidunt tellus sodales.")
                        .font(.custom("Georgia", size: 18,
                                      relativeTo: .body)) //dynamic size
                }
                HStack {
                    Button{
                        addedItem = true
                    }label: {
                        Spacer()
                        Text(12.99, format: .currency(code: "USD")).bold()
                        Image(systemName: addedItem ? "cart.fill.badge.plus" : "cart.badge.plus")
                        Spacer()
                    }
                }
                .padding()
                .background(.red, in: Capsule())
                .foregroundStyle(.white)
                .padding(5)
            }
        }
    }
}

#Preview {
    MenuItemView()
}
