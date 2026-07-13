# 1. Gerekli kütüphaneleri (Gem'leri) projeye dahil ediyoruz
require 'csv'
require 'colorize'

# 2. Aday Sınıfımız (Sadece adayın bilgilerini ve oyunu tutmaktan sorumlu)
class Aday
  attr_reader :isim, :departman, :oy_sayisi

  def initialize(isim, departman)
    @isim = isim
    @departman = departman
    @oy_sayisi = 0
  end

  def oy_ver
    @oy_sayisi += 1
  end
end

# 3. Servis Nesnemiz (Sadece ve sadece CSV Raporu oluşturmaktan sorumlu!)
class RaporlamaServisi
  def initialize(dosya_adi, aday_listesi)
    @dosya_adi = dosya_adi
    @aday_listesi = aday_listesi
  end

  def call
    puts "CSV Raporu hazırlanıyor...".yellow

    CSV.open(@dosya_adi, "w") do |csv|
      # Başlıkları ekliyoruz
      csv << ["İsim", "Departman", "Toplam Oy"]
      
      # Her bir adayın verisini CSV satırına dönüştürüyoruz
      @aday_listesi.each do |aday|
        csv << [aday.isim, aday.departman, aday.oy_sayisi]
      end
    end
    
    puts "✅ İşlem Başarılı: Oylama sonuçları '#{@dosya_adi}' dosyasına aktarıldı!".green
  end
end

# ==========================================
# --- SİMÜLASYON VE TEST AŞAMASI ---
# ==========================================

puts "--- Şirket İçi Ayın Elemanı Oylaması ---".cyan.bold

# Adayları sisteme ekliyoruz
aday1 = Aday.new("Sude", "Yazılım")
aday2 = Aday.new("Burak", "Sistem Ağ")
aday3 = Aday.new("Ahmet", "İnsan Kaynakları")

# Oylama başlıyor (Rastgele oylar verelim)
3.times { aday1.oy_ver } # Sude 3 oy aldı
2.times { aday2.oy_ver } # Burak 2 oy aldı
1.times { aday3.oy_ver } # Ahmet 1 oy aldı

puts "Oylama tamamlandı, veriler sisteme işlendi.".cyan

# Tüm adayları bir dizi (Array) içine topluyoruz
tum_adaylar = [aday1, aday2, aday3]

# Servis Nesnesini çağırıp görevi ona devrediyoruz
rapor_servisi = RaporlamaServisi.new("ayin_elemani_sonuclari.csv", tum_adaylar)
rapor_servisi.call