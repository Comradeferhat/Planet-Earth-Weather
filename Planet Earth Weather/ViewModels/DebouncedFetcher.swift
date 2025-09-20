//  DebouncedFetcher.swift
//  Planet Earth Weather


import SwiftUI
import Combine // bir veri değiştiğinde otomatik tetiklenme sistemi sağlayan protokol



class DebouncedFetcher: ObservableObject {
    @Published var cityName: String = "" //kullanıcının arama kutusuna yazdığı şey burda tutulacak
    private var cancellables = Set<AnyCancellable>()
    var onFetch: ((String) ->Void)?
    
    init() {
        $cityName // bu, cityName'in publisher versiyonu. yani cityName değiştiğinde Combine zinciri tetikleniyor
            .debounce(for: .seconds(0.8), scheduler: RunLoop.main) // ana thread üzerinde çalışarak 0.8 sn bekleyiyor eğer başka tuşa basılmazsa zincir devam ediyor, ve debounce ise sürekli tetiklenmeyi engelliyor
            .removeDuplicates() // aynı kelime tekrar edilirse çalıştırma
        
            .sink { [weak self] newValue in //sink zincirin sonunda olacak işlem
                guard !newValue.isEmpty else {return}
                self?.onFetch!(newValue)
            }
            .store(in: &cancellables) // bu aboneliği oluşturduğumuz sete koyuyoruz yoksa zincir anında kaybolur
    }
}
