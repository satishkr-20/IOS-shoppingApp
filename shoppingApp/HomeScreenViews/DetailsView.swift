//
//  DetailsView.swift
//  shoppingApp
//
//  Created by Getepay 2022 on 23/02/25.
//

import SwiftUI

struct RoundedCornerShape: Shape {
    let corners: UIRectCorner
    let radius: CGFloat

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

struct Counter : View {
    @State var count = 0
    var body: some View {
        HStack (spacing: 25) {
            Button {
                count += 1
            } label: {
               Image(systemName: "plus")
            }
            Text("\(count)").font(.title)
            
            Button {
                if count != 0 {
                    count -= 1
                }
            } label: {
               Image(systemName: "minus")
            }
        }
        .foregroundColor(.black).frame(width: 130,height: 40)
        .background(Color("1").opacity(0.15)).cornerRadius(12)
        .padding()
    }
}






struct DetailsView: View {
    
    @State var fruit: fruitTitle

    var body: some View {
        
        VStack(alignment: .leading, spacing: 25) {
            
//            ZStack {
                Image("call")
                    .resizable()
                    .edgesIgnoringSafeArea(.top)
                    .clipShape(RoundedCornerShape(corners: [.bottomLeft, .bottomRight], radius: 50))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top).edgesIgnoringSafeArea(.all)
                    .shadow(color: .gray, radius: 5, x: 5, y: 5)
                    .overlay(
                    Image("\(fruit.rawValue)")
                    
                    .resizable()
                    .frame(width: 250, height: 250, alignment: .center).offset(y: 50).shadow(color: .gray, radius: 5,x: 5, y: 5))

            
            Spacer()
            
            Text("\(fruit.rawValue) - Medium")
                .fontWeight(.medium)
                .font(.system(.title))
                .padding(.horizontal).textCase(.uppercase)
            Text("Each (3500 g 0 700 g)").padding(.horizontal)
            
            Text("Organic agr is intended to produce high quality, nutritious food that contributes to preventive health care and well- being. In view of this  it avoids the ise of fertilizers , pestisidedes  animal druga and food additives that may have adverse health effects")
                .font(.body).fontWeight(.regular).multilineTextAlignment(.leading).lineLimit(6).padding(.horizontal)
            
            HStack {
                RoundedRectangle(cornerRadius: 8).fill(Color("1")).opacity(0.15).overlay(Image(systemName: "hourglass")).font(.system(size: 40)).frame(width: 30,height: 30)
                
                VStack (alignment: .leading,spacing: 5) {
                    Text("Delivery Time")
                    Text("25-30 Min")
                }
            }.padding(.horizontal)
            
            HStack {
                Text("$1.99").fontWeight(.medium).font(.title)
                Spacer()
                Counter()
            }.padding(.horizontal)
            
            Image("notification").resizable().frame(width: 350,height: 50,alignment: .center).cornerRadius(15).shadow(color: .gray, radius: 5,x: 5,y: 5).overlay(Text("Add to cart").font(.system(.title3)).fontWeight(.medium)).padding(.horizontal)
        }
    }
}

#Preview {
    DetailsView(fruit: .apple)
}

