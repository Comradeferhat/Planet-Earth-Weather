//  FetchData.swift
//  Planet Earth Weather


import Foundation
import SwiftUI

class FetchData: ObservableObject {
    
    @Published var cityName: String = "Ankara"
    @Published var temperature: Double = 0.0
    @Published var iconName: String = "cloud.fill"
    @Published var iconColor: Color = .white   // <-- yeni eklendi
    @Published var description: String = ""
    @Published var humidity: Int = 0
    @Published var windSpeed: Double = 0.0
    
    init(cityName: String = "Ankara") {
        self.cityName = cityName
    }
    var appid: String?
    
    func fetchData() {
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(cityName)&appid=\(appid ?? "enter your appid here")"
        
        guard let realUrl = URL(string: urlString) else {
            print("bir url yoktur!")
            return
        }
        
        let sessionTask = URLSession.shared.dataTask(with: realUrl) { data,response,error in
            
            if let error = error {
                print("veri çekilirken hata oluştu \(error)")
                return
            }
            
            guard let realData = data else {
                print("veri alınamadı")
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let weather = try decoder.decode(Root.self, from: realData)
                
                DispatchQueue.main.async {
                    self.cityName = weather.name ?? "Ankara"
                    self.temperature = weather.main?.temp ?? 0.0
                    self.description = weather.weather?.first?.description ?? ""
                    self.humidity = weather.main?.humidity ?? 0
                    self.windSpeed = weather.wind?.speed ?? 0.0
                    
                    // icon mapping + renk
                    let apiIcon = weather.weather?.first?.icon ?? "01d"
                    let (sfSymbol, color) = self.mapIconAndColor(apiIcon)
                    self.iconName = sfSymbol
                    self.iconColor = color
                }
            } catch {
                print("json dönüştürme işlemi başarısız oldu \(error)")
            }
        }
        sessionTask.resume()
    }
    
    private func mapIconAndColor(_ apiIcon: String) -> (String, Color) {
        switch apiIcon {
        case "01d": return ("sun.max.fill", .yellow)
        case "01n": return ("moon.fill", .blue)
        case "02d": return ("cloud.sun.fill", .orange)
        case "02n": return ("cloud.moon.fill", .gray)
        case "09d", "09n": return ("cloud.drizzle.fill", .blue)
        case "10d", "10n": return ("cloud.rain.fill", .blue)
        case "11d", "11n": return ("cloud.bolt.fill", .purple)
        case "13d", "13n": return ("snowflake", .cyan)
        case "50d", "50n": return ("cloud.fog.fill", .gray)
        default: return ("cloud.fill", .white)
        }
    }
}
