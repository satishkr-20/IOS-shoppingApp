//
//  NearYouView.swift
//  shoppingApp
//
//  Created by Getepay 2022 on 02/03/25.
//

import SwiftUI

struct NearYouView: View {
    
    let dataArray : [PlacesModel] = [
    
        .init(id: 0, name: "Food 365 Valley", time: "9:00 - 10:00", rating: "* 4.7 | 1.5 km ", image: "Ellipse"),
        .init(id: 1, name: "Super Store", time: "9:00 - 10:00", rating: "* 4.7 | 1.5 km ", image: "call"),
        .init(id: 2, name: "Organic Farm", time: "9:00 - 10:00", rating: "* 4.7 | 1.5 km ", image: "logo"),
        .init(id: 3, name: "Big Basket", time: "9:00 - 10:00", rating: "* 4.7 | 1.5 km ", image: "notification"),
        .init(id: 4, name: "Easy Mart", time: "9:00 - 10:00", rating: "* 4.7 | 1.5 km ", image: "pencil_logo"),
        .init(id: 5, name: "Food 365 Valley", time: "9:00 - 10:00", rating: "* 4.7 | 1.5 km ", image: "Ellipse"),
        .init(id: 6, name: "Let's Shop", time: "9:00 - 10:00", rating: "* 4.7 | 1.5 km ", image: "notification"),
    ]
    
    
    var body: some View {
        ScrollView (.vertical,showsIndicators: false) {
            ForEach(dataArray, id: \.id) {
                post in HStack {
                    RoundedRectangle(cornerRadius: 15).foregroundColor(.gray.opacity(0.2)).frame(width: 100,height: 100).overlay(Image(post.image).resizable().aspectRatio(contentMode: .fit))
                    
                    VStack (alignment: .leading) {
                        Text("\(post.name)").font(.system(.headline))
                        Text("\(post.time)").font(.system(.subheadline)).foregroundColor(.gray)
                        Text("\(post.rating)")
                    }
                    
                    
                }
            }
        }
    }
}

#Preview {
    NearYouView()
}
