
require 'logger'
sunucu_logu = Logger.new('gece_vardiyasi.log')
sunucu_logu.level = Logger::WARN
puts "Sistem arka planda çalışıyor. Loglar 'gece_vardiyasi.log' dosyasına yazılıyor..."
sunucu_logu.info("Sude sisteme giriş yaptı.")
sunucu_logu.info("Rapor oluşturuldu.")
sunucu_logu.warn("Dikkat: Veritabanı yanıt süresi uzadı (400ms)!")
sunucu_logu.error("KRİTİK HATA: Ödeme API'sine ulaşılamıyor!")
puts "Simülasyon bitti. Lütfen klasörünüzdeki log dosyasını kontrol edin."