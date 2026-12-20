# Set Defteri

Arkadaş grubu için ortak spor defteri: set ve kilo kaydı, ne zaman ağırlık artırılacağını söyleyen koç, kalori hesaplayıcı, herkesin programı ve değişiklik geçmişi. Türkçe, İngilizce ve İtalyanca. En fazla 20 kişilik grup.

Ücretli API yok, kurulacak program yok. Ortak veritabanı olarak Supabase'in ücretsiz planı kullanılır.

---

## Kurulum: adım adım (yaklaşık 20 dakika)

Üç iş yapacaksın: **(A)** Supabase'te ücretsiz veritabanı aç, **(B)** dosyaları GitHub'a yükle ve siteyi aç, **(C)** arkadaşlarına hesap aç.

### A) Supabase: ortak veritabanı

1. **supabase.com**'a gir, sağ üstten **Start your project**'e bas, GitHub hesabınla giriş yap.
2. **New project**'e bas.
   - *Name:* `set-defteri`
   - *Database Password:* uzun bir şifre yaz ve bir yere kaydet (siteye girmek için değil, sadece veritabanı için).
   - *Region:* **Central EU (Frankfurt)** veya sana en yakın Avrupa bölgesi.
   - **Create new project**'e bas. 1–2 dakika hazırlanmasını bekle.
3. Sol menüden **SQL Editor**'e gir.
   - Bu klasördeki `setup.sql` dosyasını bilgisayarında not defteriyle aç, **hepsini** kopyala.
   - SQL Editor'deki boş alana yapıştır, sağ alttaki **Run**'a bas.
   - Altta "Success" yazmalı. (Bir uyarı penceresi çıkarsa "Run this query" de.)
4. **Yeni kayıtları kapat** (yabancı biri hesap açamasın):
   - Sol menü **Authentication** → **Sign In / Providers** (bazı sürümlerde **Providers** veya **Settings**).
   - **Allow new users to sign up** seçeneğini **kapat** ve kaydet.
   - **Email** sağlayıcısının açık kaldığından emin ol.
5. **İki değeri kopyala:**
   - Sol alttaki dişli **Project Settings** → **API** (veya üstteki **Connect** butonu).
   - **Project URL** → `https://xxxxxxxx.supabase.co` gibi bir adres.
   - **anon public** (yeni sürümlerde **publishable**) anahtar → uzun bir metin.
   - ⚠️ **service_role** / **secret** anahtarını **asla** kopyalama, hiçbir yere yazma.

### B) GitHub: siteyi yayınla

1. **github.com**'da sağ üstteki **+** → **New repository**.
   - *Repository name:* `set-defteri`
   - **Public** seç (GitHub Pages ücretsiz planda herkese açık depoda çalışır. Kodda gizli bir şey yok, sorun değil).
   - **Create repository**'ye bas.
2. Açılan sayfada **uploading an existing file** bağlantısına tıkla.
3. Bu zip'ten çıkan **tüm dosya ve klasörleri** (index.html, config.js, setup.sql, README.md, LICENSE, .gitignore ve **vendor** klasörü) sürükleyip bırak. En alttaki **Commit changes**'e bas.
   - `vendor` klasörü mutlaka yüklensin, yoksa yazı tipi ve giriş çalışmaz.
4. Depoda **config.js** dosyasına tıkla → sağ üstteki **kalem** (Edit) simgesi.
   - `supabaseUrl: ""` tırnaklarının arasına Project URL'i yapıştır.
   - `supabaseAnonKey: ""` tırnaklarının arasına anon / publishable anahtarı yapıştır.
   - Sağ üstte **Commit changes…** → **Commit changes**.
5. Depoda **Settings** → sol menüde **Pages**.
   - *Source:* **Deploy from a branch**
   - *Branch:* **main**, klasör **/ (root)** → **Save**.
   - 1–3 dakika bekle, sayfayı yenile. Üstte `https://KULLANICI-ADIN.github.io/set-defteri/` adresi çıkar. Site bu.

### C) Arkadaşlarına hesap aç (en fazla 20 kişi)

1. Supabase'te **Authentication** → **Users** → **Add user** → **Create new user**.
2. Arkadaşının e-postasını ve geçici bir şifre yaz (en az 8 karakter). **Auto Confirm User** kutusunu işaretle → **Create user**.
3. Kendin dahil herkes için tekrarla.
4. Arkadaşlarına site adresini, e-postalarını ve geçici şifrelerini gönder.

### Arkadaşların ilk girişte ne yapacak?

1. Siteyi açar, e-posta ve şifresiyle **Giriş**'e basar.
2. "Sen kimsin?" kutusunda **kendi adını** seçer (Ahmet, Ege, Eray hazır). Listede yoksa adını yazıp **Listede yokum, beni ekle**'ye basar. Bu bir kez yapılır.
3. **Hakkında** → **Hesap** bölümünden geçici şifresini kendi şifresiyle değiştirir.

> Bir isim yanlış kişi tarafından sahiplenilirse: Supabase → **Table Editor** → `items` tablosunda o kişinin `people` satırındaki `owner` hücresini boşalt (NULL yap). Doğru kişi tekrar seçebilir.
> Şifresini unutan olursa: Supabase → **Authentication** → **Users**'ta kişinin yanındaki menüden yeni şifre ver ya da kullanıcıyı silip yeniden oluştur. Silinen kullanıcının kayıtları kaybolmaz, sahipsiz kalır; kişi girişte adını yeniden seçer.

---

## Günlük kullanım

| Sekme | Ne yaparsın |
|---|---|
| **Bugünkü antrenman** | Günün hareketleri gelir. Her sete kilo, tekrar, RIR yaz → **Kaydet**. Koç bir dahaki sefer için "Ağırlığı artır / Bu hafta artırma / Biraz geri çek" der. **"82,5 kg doldur"** butonu önerilen kiloyu kutulara yazar. |
| **İlerleme** | Hareketlerin son ve en yüksek kilosu, e1RM grafiği. Hareket adına basınca geçmiş ve grafik açılır. |
| **Programlar** | Herkesin kullandığı program. Kendi programında **Düzenle** → değiştir → "Neden değiştirdin?" yaz → **Kaydet**. Arkadaşın programını **Bunu ben de kullanayım** ile kopyalarsın. Fotoğraf veya PDF ekleyebilirsin. |
| **Beslenme** | "200 g tavuk göğsü, 150 g pilav, 2 yumurta" yaz → **Hesapla** → **Öğüne ekle**. Günlük kalori ve protein hedefini koyabilirsin. |
| **Koç** | "leg press artırayım mı", "bu haftaki durumum", "rekorlarım", "100 g yulaf kaç kalori" gibi sorular. |
| **Ücretsiz programlar** | Topluluğun önerdiği ücretsiz programlar ve açık kaynak araçlar. |
| **Hakkında** | Sağlık uyarısı, gizlilik, telif ve lisanslar. Hesap, yedek indirme/geri yükleme, verilerimi sil. |

Sağ üstteki **TR / EN / IT** ile dil değişir. Üstteki isimlere basarak arkadaşlarının sayfasına bakarsın. Yalnızca kendi sayfanda kayıt girebilirsin.

---

## Bilmen gerekenler

- **1 hafta kimse girmezse** Supabase ücretsiz projeyi uyutur (veriler silinmez). Supabase panelinde projeye gir, **Restore project**'e bas. Sınav dönemlerinde birinin haftada bir siteyi açması yeterli.
- **Ücretsiz plan sınırları:** 500 MB veritabanı, aylık 50.000 aktif kullanıcı. 20 kişilik grup için fazlasıyla yeter.
- **config.js boşsa** site veriyi sadece her kişinin kendi tarayıcısında tutar. Hiçbir şey paylaşılmaz.
- **Yerel yapay zekâ:** Koç sekmesinde "Yerel modeli yükle" (isteğe bağlı) Qwen2.5-1.5B modelini tarayıcıda çalıştırır. Ücretsiz, Chrome/Edge + WebGPU ister, ilk açılışta yaklaşık 1 GB indirir.

## Güvenlik

- Veritabanında satır düzeyi güvenlik (RLS) açık. Giriş yapmamış biri hiçbir şey okuyamaz. Herkes sadece kendi kaydını ekler, değiştirir, siler. Bu kurallar `setup.sql` içinde.
- Yeni üye kaydı kapalı. Hesapları sadece sen açarsın.
- `config.js` içindeki anon / publishable anahtar herkese açık olmak için tasarlanmıştır; depoya koymak güvenlidir. **service_role / secret anahtarı asla koyma.**
- Site, birinin başkası adına yazdığı kayıtları göstermez. Yedekten geri yüklenen ve veritabanından gelen tüm veriler doğrulanır. Ekrana yazılan her metin HTML olarak değil düz metin olarak işlenir.
- Reklam, analiz, izleme yok. Yazı tipi ve Supabase kütüphanesi `vendor/` klasöründen yüklenir; Google'a veya başka bir CDN'e istek gitmez (yerel model hariç).

## Telif ve lisanslar

- Kod: **MIT** (`LICENSE`).
- Yazı tipi: **Archivo**, SIL Open Font License 1.1 (`vendor/fonts/OFL-Archivo.txt`).
- **supabase-js** 2.119.2: MIT (`vendor/LICENSE-supabase-js.txt`).
- **WebLLM** (@mlc-ai/web-llm, Apache-2.0) ve **Qwen2.5-1.5B-Instruct** (Apache-2.0): sadece kullanıcı butona basarsa indirilir, depoda yok.
- Besin değerleri: **USDA FoodData Central** ortalamalarına göre yaklaşık değerler; kamu malı (CC0 1.0). https://fdc.nal.usda.gov/
- Programlardan yalnızca hareket adları, set ve tekrar sayıları var. **Orijinal PDF'ler ve program fotoğrafları depoda yok.** "3 Day Full Body Mass Gain" PDF'i telifli bir üründür; "Guray's Hypertrophy Max" fotoğrafı başkasının tasarımıdır. Bunları herkese açık depoya koyma (`.gitignore` onları dışarıda tutar). İstersen sitedeki **Fotoğraf / PDF ekle** butonuyla sadece grubunun göreceği şekilde ekle.

Koç önerileri genel bilgidir, tıbbi tavsiye değildir. Ağrı veya sakatlık varsa antrenmanı bırakın.
