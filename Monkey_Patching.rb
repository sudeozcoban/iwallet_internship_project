puts " Monkey patching öncesi"
mesaj= "merhaba dunya"

class  String
    def sesliharflerisil
        self.delete('aeıioöuüAEIİOUÖÜ')
    end
end

puts "monkey patching sonrası"
yenimesaj= "proje ilerlemesi iyi"
puts mesaj.sesliharflerisil
puts yenimesaj.sesliharflerisil
puts "Sude Ozcoban".sesliharflerisil
