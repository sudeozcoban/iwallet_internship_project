require 'net/http'
require 'json'
puts "sunucuya baglanılıyor"

hedefadres = URI("https://jsonplaceholder.typicode.com/users/1")
cevap = Net:: HTTP.get_response(hedefadres)
puts "sunucudan gelen durum kodu : #{cevap.code}"
if cevap.is_a?(Net:: HTTPSuccess)
  kullanici_verisi=JSON.parse(cevap.body)
  puts"basarılı gelen veirler:"
  puts"isim: #{kullanici_verisi['name']}"
  puts "E-posta: #{kullanici_verisi['email']}"
  puts "Şirket: #{kullanici_verisi['company']['name']}"
else
  puts "sunucuya ulasılamadı"
end
