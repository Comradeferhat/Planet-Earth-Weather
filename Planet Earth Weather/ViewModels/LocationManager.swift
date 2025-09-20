//  LocationManager.swift
//  Planet Earth Weather


import Foundation
import CoreLocation // apple'ın gps,koordinat,adres çevirme kütüphanesi
//nsobject delegate sistemini kullanbilmek için; aslında gerekli işlemleri yapacak classın bu class olduğunu söylemek için
//CLLocationManagerDelegate ise konum güncellemelerini almak için
class LocationManager: NSObject, ObservableObject , CLLocationManagerDelegate {
    
    private let manager = CLLocationManager() //apple'ın konum yöneticisi
    
    @Published var cityName: String? //konumdan çözülen şehrin adı
    
    override init() {
        super.init()
        manager.delegate = self // bu sınıf konum geri dönüşlerini alacak
        manager.desiredAccuracy = kCLLocationAccuracyBest //gps'in en doğru sonuçları vermesini istiyoruz
    }
    
    func requestLocation() { //kullanıcıdan izin istiyor
        manager.requestWhenInUseAuthorization()
        manager.requestLocation() // 1 kere için isteme oluyor
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return } // kullanıcıya ait güncel konumlar alınıyor ve biz kullanmak üzere ilkini alıyoruz
        
        let geocoder = CLGeocoder()//koordinatları şehir isimlerine dönüştürecek nesnemiz
        
        geocoder.reverseGeocodeLocation(location) { placemarks ,errors in // bize geri dönüş olarak yer işareti ve error değeri verir ve biz bu değerleri completionHandler dediğimiz özel bir closure ile işleme alırız
            
            if let error = errors {
                print("geocoder da hata bulundu \(error)")
                return
            }
            
            if let placemark = placemarks?.first {
                DispatchQueue.main.async {
                    self.cityName = placemark.locality ?? "Bilinmiyor"
                    print("Şehir Bulundu")
                }
            }
        }
    }
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("konum alınamadı: \(error)") // konumun alınamaması durumunda hata mesajı yazdırılır
    }
}
