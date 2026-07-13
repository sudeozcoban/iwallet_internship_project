# --- PROC TESTİ ---
def proc_restorani
  puts "1. Proc Restoranı açıldı."
  
  # Proc tanımlıyoruz ve içine bir 'return' koyuyoruz
  sinirli_sef_proc = Proc.new { return "!!! Proc Şefi işi bıraktı ve restoranı kapattı !!!" }
  
  # Proc'u çalıştırıyoruz
  sinirli_sef_proc.call
  
  # AŞAĞIDAKİ SATIR ASLA ÇALIŞMAYACAK!
  puts "2. Proc Restoranı kapanıyor. (Bunu asla ekranda göremeyeceksin)"
end


# --- LAMBDA TESTİ ---
def lambda_restorani
  puts "1. Lambda Restoranı açıldı."
  
  # Lambda tanımlıyoruz ve içine bir 'return' koyuyoruz
  sakin_sef_lambda = -> { return "--- Lambda Şefi sadece yemeği iptal etti ---" }
  
  # Lambda'yı çalıştırıyoruz
  sakin_sef_lambda.call
  
  # LAMBDA METODU TERK ETMEDİĞİ İÇİN BU SATIR ÇALIŞACAK!
  puts "2. Lambda Restoranı normal bir şekilde günü tamamladı ve kapanıyor."
end


# Metodları çağırıp sonuçları görelim
puts proc_restorani
puts "\n-------------------------------------------------\n\n"
puts lambda_restorani