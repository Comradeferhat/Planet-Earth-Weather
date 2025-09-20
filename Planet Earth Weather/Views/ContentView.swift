//  ContentView.swift
//  Planet Earth Weather

import SwiftUI

struct ContentView: View {
    @State private var selectedCity: String = ""
    @StateObject var weather = FetchData()
    @StateObject var locationManager = LocationManager()
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Arka plan
                Image("background")
                    .resizable()
                    .ignoresSafeArea()
                    .scaledToFill()
                
                VStack {
                    WeatherIcon(weather: weather)
                        .padding(.top, 80)
                        .onAppear {
                            if selectedCity.isEmpty {
                                locationManager.requestLocation()
                            }
                        }
                        .onReceive(locationManager.$cityName.compactMap { $0 }) { city in
                            if selectedCity.isEmpty {
                                selectedCity = city
                                weather.cityName = city
                                weather.fetchData()
                            }
                        }
                    
                    Spacer()
                    
                    NavigationLink {
                        cityList(onCitySelected: { city in
                            selectedCity = city
                            weather.cityName = city
                            weather.fetchData()
                        })
                    } label: {
                        Text("See Other Cities")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding()
                            .frame(width: 250)
                            .background(Color.blue.opacity(0.8))
                            .cornerRadius(25)
                            .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 3)
                    }
                    .padding(.bottom, 40)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
}

#Preview {
    ContentView()
}
