# Fatura İşlemlerini Yöneten Sınıfımız
class FaturaOlusturucu
  def initialize(urun_fiyatlari)
    @urun_fiyatlari = urun_fiyatlari
  end

  # Faturayı hesapla, dışarıdan gelen Lambda kuralını uygula!
  def faturayi_kes(hesaplama_kurali)
    # Sepetteki tüm ürünlerin fiyatlarını topluyoruz
    ham_toplam = 0
    @urun_fiyatlari.each { |fiyat| ham_toplam += fiyat }
    
    # Dışarıdan gelen Lambda'yı '.call' ile çalıştırıp ham toplamı içine atıyoruz
    odenecek_tutar = hesaplama_kurali.call(ham_toplam)
    
    puts "Sepet Ham Tutarı: #{ham_toplam} TL"
    puts "Uygulanan İşlem Sonrası Ödenecek Tutar: #{odenecek_tutar} TL"
    puts "--------------------------------------------------"
  end
end

# ==========================================
# --- SİMÜLASYON VE TEST AŞAMASI ---
# ==========================================

# Sepetteki ürünlerin fiyatları (Örn: 100 TL, 250 TL, 50 TL)
sepet = [100, 250, 50] 
fatura = FaturaOlusturucu.new(sepet)

# 1. KURAL: Normal müşteri için %18 KDV ekleyen Lambda
kdv_kurali = -> (tutar) { tutar + (tutar * 0.18) }

# 2. KURAL: Üniversite öğrencileri için sepete %15 özel indirim yapan Lambda
ogrenci_indirimi_kurali = -> (tutar) { tutar - (tutar * 0.15) }


puts "--- STANDART MÜŞTERİ FATURASI ---"
fatura.faturayi_kes(kdv_kurali)

puts "--- ÜNİVERSİTE ÖĞRENCİSİ FATURASI ---"
fatura.faturayi_kes(ogrenci_indirimi_kurali)