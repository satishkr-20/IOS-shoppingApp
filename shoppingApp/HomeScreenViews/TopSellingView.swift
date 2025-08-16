//
//  TopSellingView.swift
//  shoppingApp
//
//  Created by Getepay 2022 on 24/02/25.
//

import SwiftUI

struct TopSellingView: View {
    
    
    
    let images : [FruitModel] = [
        .init(id: 0, title: .apple, image: "Ellipse", price: "3.44$", color: "2"),
        .init(id: 1, title: .orange, image: "call", price: "3.44$", color: "1"),
        .init(id: 2, title: .avocado, image: "artboat", price: "3.44$", color: "2"),
        .init(id: 3, title: .appricot, image: "logo", price: "3.44$", color: "1"),
        .init(id: 4, title: .banana, image: "notification", price: "3.44$", color: "2"),
        .init(id: 5, title: .blackberry, image: "pencil_logo", price: "3.44$", color: "1")
    
    ]
    var body: some View {
        ScrollView(.horizontal,showsIndicators: false) {
            HStack(alignment: .center,spacing: 20) {
                ForEach(images , id: \.id) { post in
                    NavigationLink(destination: DetailsView(fruit : post.title)) {
                        FruitCardView(fruits: post)
                    }
                }
            }
        }
    }
}

#Preview {
    TopSellingView()
}
