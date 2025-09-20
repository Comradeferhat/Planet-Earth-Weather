//  cityList.swift
//  Planet Earth Weather


import SwiftUI

struct cityList: View {
    
    @StateObject private var fetcher = DebouncedFetcher()
    @State private var history: [String] = []
    private let historyManager = userDefaults()
    
    var onCitySelected: (String)-> Void = {_ in}
    
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Enter city", text: $fetcher.cityName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                    .onSubmit {
                        let city = fetcher.cityName
                            .trimmingCharacters(in: .whitespacesAndNewlines)
                            .lowercased()
                        
                        guard !city.isEmpty else { return }
                        
                        if !history.contains(city) {
                            history.append(city)
                            historyManager.save(history)
                        }
                        onCitySelected(city) // Seçilen şehri ContentView’e gönder
                    }
                
                List {
                    ForEach(history, id: \.self) { city in
                        Button(city) {
                            onCitySelected(city) // Buradan da ContentView’e gider
                        }
                    }
                    .onDelete(perform: deleteItems)
                }
            }
            .onAppear {
                history = historyManager.load()
                // DebouncedFetcher’dan gelenleri yakala
                fetcher.onFetch = { city in
                    onCitySelected(city)
                }
            }
        }
        .navigationTitle("City List")
        .navigationBarTitleDisplayMode(.large)
    }
    
    private func deleteItems(at offsets: IndexSet) {
        history.remove(atOffsets: offsets)
        historyManager.save(history)
    }
}

#Preview {
    cityList()
}
