class KarsilamaSistemi
  roller= ["admin", "stajyer", "yonetici", "kullanici"]
  roller.each do |rol|

    define_method("karsila_#{rol}") do |isim|
    puts "sisteme giris basarılı hosgeldin #{rol.upcase} #{isim}"
  end
end
end


sistem =  KarsilamaSistemi.new
puts "methodlar calısıyor"

sistem.karsila_admin("sude")
sistem.karsila_stajyer("burak")
sistem.karsila_yonetici("ahmet")
