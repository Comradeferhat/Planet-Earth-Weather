//  WeatherIcon.swift
//  Planet Earth Weather

import SwiftUI

struct WeatherIcon: View {
    
    @ObservedObject var weather: FetchData
    
    var body: some View {
        VStack(spacing: 15) {
            // şehir
            Text(weather.cityName)
                .font(.title)
                .fontWeight(.light)
                .shadow(radius: 2)
            
            // ikon
            Image(systemName: weather.iconName)
                .foregroundColor(weather.iconColor)
                .font(.system(size: 70))
            
            // sıcaklık
            Text("\(Int(weather.temperature.rounded()))°C")
                .font(.title2)
                .shadow(radius: 2)
            
            // açıklama
            Text(weather.description.capitalized)
                .font(.subheadline)
                .shadow(radius: 1)
            
            // nem ve rüzgar
            HStack(spacing: 40) {
                VStack {
                    Text("💧 Humidity")
                    Text("\(weather.humidity)%")
                }
                VStack {
                    Text("💨 Wind Speed")
                    Text("\(weather.windSpeed, specifier: "%.1f") m/s")
                }
            }
            .font(.subheadline)
            .shadow(radius: 1)
            .padding(.top, 10)
        }
    }
}

#Preview {
    let previewWeather = FetchData(cityName: "PreviewCity")
    previewWeather.temperature = 25
    previewWeather.iconName = "sun.max.fill"
    previewWeather.iconColor = .yellow
    previewWeather.description = "Clear sky"
    previewWeather.humidity = 40
    previewWeather.windSpeed = 3.5
    
    return WeatherIcon(weather: previewWeather)
}
