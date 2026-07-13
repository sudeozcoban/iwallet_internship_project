require 'net/http'
require 'json'
puts "hazırlanan veri uzak sunucuya yollanılıyor"

hedef_adres= URI("https://jsonplaceholder.typicode.com/posts")

yenikayit={
  title: 'sunger kesim raporu' ,
  body: 'dtoklarda fire ile kesım yapıldı' ,
  userId: 1
}

istek= Net::HTTP::Post.new(hedef_adres)

istek['Content-Type'] = 'application/json'

istek.body = yenikayit.to_json

cevap =Net::HTTP.start(hedef_adres.hostname, hedef_adres.port, use_ssl: true) do |http|
  http.request(istek)
end
puts"sunucudan gelen durum kodu: #{cevap.code}"
puts "sunucunun verdiği yanıt:"
puts cevap.body
