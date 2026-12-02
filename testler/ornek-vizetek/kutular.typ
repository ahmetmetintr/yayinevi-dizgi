// Bilgi kutusu testi: kutu başlığı metninden ayrılıp sayfa dibinde yalnız kalmaz.
// Dolgu her kutuda bir satır uzar: kutular sayfanın her yüksekliğine, sayfa dibine de denk gelir. Metin iki
// satırdır: bölünemediği için sonraki sayfaya geçer; başlık da onunla gitmelidir.
#import "/eklenti/skills/dizgi/sablon/kitap.typ": kitap
#import "/eklenti/skills/dizgi/sablon/profiller.typ": vizetek-telif
#import "/eklenti/skills/dizgi/sablon/ogeler.typ": *
#show: kitap.with(..vizetek-telif, baslik: "Kutular", yazar: "Dr. Deneme YAZAR", yayinevi: "Örnek Yayıncılık",
  kunye: (("ISBN", "978-000-00-0000-0"),))
#icindekiler-sayfasi()
#ana-metin-baslat()
= Kutular
#for i in range(40) [
  #for j in range(calc.rem(i, 7) + 1) [Dolgu cümlesi kutunun sayfadaki yerini her seferinde biraz aşağı kaydırır. ]

  #kutu(baslik: [Kutu başlığı #i])[Gövde #i başlıyor. Kutunun metni iki satır sürer; iki satırlık paragraf sayfa sonunda bölünmez.]
]
