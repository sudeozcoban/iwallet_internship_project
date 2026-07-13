def rapor_olustur
  puts "1. Rapor hazırlığı başladı (Metodun kendi içi)."
  yield #dısardan gelen komut calıstıırlır burada
  puts "3. Rapor tamamlandı ve kapatıldı (Metodun kendi içi)."
end
puts "--- 1. Deneme ---"
rapor_olustur { puts "2. SADECE SATIŞ VERİLERİ eklendi! (Dışarıdan gelen blok)" }
puts "\n--- 2. Deneme ---"
rapor_olustur do
  puts "2. GÜVENLİK LOGLARI eklendi! (Dışarıdan gelen blok)"
  puts "2.1. Sunucu durumu kontrol edildi."
end