class Veritabanıarayuzu
  def method_missing(metodadi, *argumanlar) #metodadı=cagırılan hayalet metodun adı argumanlarda o methoda gonderilen veriler
    metodmetni= metodadi.to_s
    if metodmetni.start_with?("bul_")
      arananalan=metodmetni.sub("bul_","")
      aranandeger= argumanlar.first
      puts "bilgi: veirtabanında '#{arananalan}'sutunu ıcınde '#{aranandeger }' değeri aranıyor"
    else
      super  #super diyerel rubynın normal hata verme surecını baslatıyoruz
    end
  end
end
 sistem = Veritabanıarayuzu.new
  
puts "hayalet methodlar calısıyor"
sistem.bul_departman("yazılım")# sınıfın ıcınde buldepartman vb diye bır method yok
sistem.bul_stok("sunger part1")
sistem.bul_isim("ahmet")
puts "hatalı method denemesi"