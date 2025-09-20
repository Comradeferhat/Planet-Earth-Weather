//
//  userDefaults.swift
//  Planet Earth Weather
//
//  Created by E3<F on 14.09.2025.
//

import Foundation

class userDefaults {
    private let key  = "searchHistory"
    
    func load() -> [String] {
        UserDefaults.standard.stringArray(forKey: key) ?? []
    }
    
    func save(_ history: [String]) {
        UserDefaults.standard.set(history, forKey: key)
    }
}
