//
//  OrderView.swift
//  projectPractive
//
//  Created by Tien Nguyen  on 18/9/25.
//
import SwiftUI

struct OrderView: View {
    var order: [Int]
    var body: some View {
        ZStack(alignment: .top){
            Text("We deliver pizza to your door")

            ScrollView{
                ForEach(order, id: \.self){ order in
                    OrderRowView(order: order)
                        .padding(4)
                        .padding(.bottom, 5)
                        .padding([.leading, .trailing], 7)
                        .background(.regularMaterial)
                        .cornerRadius(17)
                        .shadow(radius: 7)
                }
            }
            .padding(.top,70)
            
            HStack {
                Text("Order pizza")
                    .font(.title)
                Spacer()
                Label{
                    Text(59.99, format: .currency(code:"USD"))
                }
                icon:{
                    Image(systemName: order.isEmpty ? "cart"
                          : "cart.circle.fill")
                }
            }
            .padding()
            .background(.ultraThinMaterial)
        
        }
        .padding()
        .background(Color("darkBlue"))
    }
}


#Preview {
    OrderView(order: [1,2,3,4,7])
}
