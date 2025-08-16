//
//  OnBoardingScreenView.swift
//  shoppingApp
//
//  Created by Getepay 2022 on 23/02/25.
//

import SwiftUI

struct OnBoardingScreenView: View {
    var body: some View {
        NavigationView{
            
            VStack(spacing: 30){
                Spacer()
                Image("american_flags").resizable().aspectRatio(contentMode: .fit).padding()
                
                VStack(alignment: .leading, spacing: 10){
                    Text("Order your Favourite Fruits").fontWeight(.bold).font(.system(.largeTitle))
                    Text("Eat fresh fruits and try to be healthy").font(.system(.title3)).foregroundColor(.black.opacity(0.7))
                }
                Spacer()
                NavigationLink (destination: HomeScreen()){
                    RoundedRectangle(cornerRadius: 12).fill(.blue).frame(width: 280,height: 60,alignment: .trailing)
                        .overlay(HStack(spacing: 10) {
                            Text("Next").font(.system(.title)).fontWeight(.bold)
                            Image(systemName: "chevron.right")
                        }.foregroundColor(.white))
                    
                }
                Spacer()
            }.navigationTitle("").navigationBarBackButtonHidden(true).navigationBarHidden(true)
        }
    }
}

#Preview {
    OnBoardingScreenView()
}
