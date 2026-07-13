require 'byebug'

class Aday
  attr_reader :isim, :oy_sayisi

  def initialize(isim)
    @isim = isim
    @oy_sayisi = 0
  end

  def oy_ver
    #  hatalı satır @koymadı
    byebug 
    oy_sayisi = oy_sayisi + 1 
  end
end

aday = Aday.new("Sude")
puts "Başlangıç oyu: #{aday.oy_sayisi}"

aday.oy_ver
aday.oy_ver

puts "Güncel oy: #{aday.oy_sayisi}"