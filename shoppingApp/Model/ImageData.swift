//
//  ImageData.swift
//  shoppingApp
//
//  Created by Getepay 2022 on 23/02/25.
//

import Foundation


struct FruitModel {
    var id : Int
    var title : fruitTitle  // rawValue.
    var image : String
    var price : String
    var color : String
}
enum fruitTitle : String {
    case apple, appricot, avocado , banana , blackberry , cherry , dragonFruit , fig , grapes, kiwi , lemon , mango , muskmelon , orange , papaya , pear, pineApple, plum , raspberry , strawberry , watermelon
}
