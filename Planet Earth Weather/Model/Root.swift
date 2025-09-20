//  DataModel.swift
//  Planet Earth Weather

import Foundation

struct Root: Codable  {
    var main:Main?
    var weather:[Weather]?
    var wind:Wind?
    var name:String?
}

struct Main: Codable {
    var temp: Double?
    var pressure:Int?
    var humidity:Int?
}

struct Weather: Codable {
    var id:Int?
    var main:String?
    var description:String?
    var icon: String?
}

struct Wind: Codable {
    var speed:Double?
    var deg:Int?
}
