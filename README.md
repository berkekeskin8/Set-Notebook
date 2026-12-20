# Set Defteri

Arkadaş grupları için ortak antrenman defteri. Setlerini gir, koç bir sonraki ağırlığı söylesin; arkadaşlarının programlarını, ilerlemesini ve programı neden değiştirdiklerini tek yerden gör.

**Türkçe · English · Italiano** · Ücretsiz · Açık kaynak (MIT) · Ücretli API yok

> **EN:** A shared workout log for groups of friends. Log your sets, get a next-weight suggestion from a rule-based coach, track calories, and see everyone's programs and progress. Plain HTML/JS, no build step, free Supabase backend.

---

## Özellikler

- **Antrenman kaydı:** Programındaki günün hareketlerine kilo, tekrar ve RIR girersin.
- **Koç:** Çift ilerleme kuralıyla "ağırlığı artır", "bu hafta artırma" ya da "biraz geri çek" der. Güç tahmini düşerse yorgunluk uyarısı verir, birden çok harekette düşüş varsa hafif hafta (deload) önerir.
- **İlerleme:** Son ve en yüksek kilo, tahmini 1 tekrar maksimumu (e1RM) ve grafik.
- **Programlar:** Herkesin kullandığı program bir kartta. Her değişiklik bir "neden" notuyla geçmişe kaydedilir. Arkadaşının programını tek tıkla kendine kopyalayabilirsin; fotoğraf veya PDF eklenebilir.
- **Beslenme:** "200 g tavuk göğsü, 150 g pilav, 2 yumurta" yazınca kalori ve makroları hesaplar. Günlük hedef koyulabilir, listede olmayan yiyecek eklenebilir.
- **Ücretsiz programlar:** Topluluğun önerdiği ücretsiz programlar ve açık kaynak araçlar, gün sayısına göre süzülebilir.
- **Ortak veri:** Grup üyeleri aynı verileri canlı görür. Herkes yalnızca kendi kayıtlarını değiştirebilir.
- **Üç dil:** Türkçe, İngilizce, İtalyanca.
- **Yerel yapay zekâ (isteğe bağlı):** Serbest sorular için tarayıcıda çalışan bir dil modeli. API anahtarı gerekmez.

## Teknoloji

| Parça | Ne kullanıldı |
|---|---|
| Arayüz | Tek dosya HTML + CSS + JavaScript, derleme adımı yok |
| Veritabanı ve giriş | [Supabase](https://supabase.com) (Postgres, satır düzeyi güvenlik, canlı güncelleme), ücretsiz plan |
| Yayın | GitHub Pages |
| Yerel model | [WebLLM](https://github.com/mlc-ai/web-llm) + Qwen2.5-1.5B-Instruct, yalnızca kullanıcı isterse yüklenir |
| Besin değerleri | [USDA FoodData Central](https://fdc.nal.usda.gov/) ortalamaları |

## Dosyalar

```
index.html     Sitenin tamamı
config.js      Supabase adresi ve herkese açık (anon / publishable) anahtar
setup.sql      Veritabanı tablosu, güvenlik kuralları, başlangıç verisi
vendor/        Supabase kütüphanesi ve Archivo yazı tipi (lisanslarıyla)
```

## Kendi kopyanı kur

1. **Supabase:** Ücretsiz bir proje aç. **SQL Editor**'de `setup.sql`'in tamamını çalıştır. **Authentication → Sign In / Providers**'ta yeni üye kaydını kapat.
2. **Anahtar:** **Project Settings → API Keys**'ten Project URL'i ve **publishable** (ya da **anon**) anahtarı `config.js`'e yaz.
   ⚠️ `secret` / `service_role` anahtarını asla bu dosyaya ya da depoya koyma.
3. **GitHub Pages:** Depoyu fork'la ya da dosyaları yükle. **Settings → Pages → Deploy from a branch → main / (root)**.
4. **Kullanıcılar:** **Authentication → Users → Add user → Create new user** (Auto Confirm işaretli). Grup en fazla 20 kişi.
5. **İlk giriş:** Her üye e-posta ve şifresiyle girer, "Sen kimsin?" kutusunda kendi adını seçer.

`config.js` boş bırakılırsa site veriyi sadece her kişinin kendi tarayıcısında tutar; kurulum gerektirmez.

## Güvenlik ve gizlilik

- Satır düzeyi güvenlik açık: giriş yapmamış biri hiçbir şey okuyamaz, herkes yalnızca kendi kaydını ekler, değiştirir ve siler.
- Yeni üye kaydı kapalı; hesapları grup yöneticisi açar.
- Başkası adına yazılmış kayıtlar gösterilmez. Veritabanından ve yedek dosyalarından gelen veriler doğrulanır. Ekrana yazılan her şey düz metin olarak işlenir.
- Reklam, analiz ya da izleme kodu yok. Yazı tipi ve kütüphane depodan yüklenir; Google'a veya başka bir CDN'e istek gitmez (yerel model hariç).
- Ücretsiz Supabase projeleri 1 hafta kullanılmazsa uyutulur; panelden **Restore project** ile geri açılır, veriler silinmez.

## Uyarılar

- Koç önerileri genel antrenman kurallarına dayanır, **tıbbi tavsiye değildir**. Ağrı veya sakatlıkta antrenmanı bırakın.
- Besin değerleri yaklaşıktır.
- Programlardan yalnızca hareket adları, set ve tekrar sayıları tutulur. Programların orijinal dokümanları ve görselleri bu depoda **yoktur**; telifli içerikleri herkese açık depoya koymayın.
- Adı geçen ürün ve marka adları sahiplerine aittir; bu projenin onlarla bir bağı yoktur.

## Lisans

- Kod: [MIT](LICENSE)
- Archivo yazı tipi: SIL Open Font License 1.1 (`vendor/fonts/OFL-Archivo.txt`)
- supabase-js: MIT (`vendor/LICENSE-supabase-js.txt`)
- WebLLM ve Qwen2.5-1.5B-Instruct: Apache-2.0
- USDA FoodData Central: kamu malı (CC0 1.0)
