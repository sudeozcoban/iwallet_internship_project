
selamlama_procu = Proc.new { |isim| puts "Sisteme giriş yapıldı. Hoş geldin, #{isim}!" }
puts "--- Sabah Vardiyası ---"
selamlama_procu.call("Sude")

puts "\n--- Akşam Vardiyası ---"
selamlama_procu.call("Burak")
