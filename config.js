// Set Defteri ayarları
// Ortak veritabanı için Supabase projenin iki değerini tırnakların arasına yapıştır.
// İkisini de Supabase panelinde Project Settings -> API (veya "Connect") sayfasında bulursun.
// Boş bırakırsan site veriyi sadece her kişinin kendi tarayıcısında tutar.
// Buraya SADECE "anon" / "publishable" anahtarı yaz. "service_role" / "secret" anahtarını ASLA yazma.
window.SET_DEFTERI_CONFIG = {
  supabaseUrl: "https://obdbqozzzshklxaihgjg.supabase.co",
  supabaseAnonKey: "sb_publishable_D1zsglP9aPchfoecC9DxWw_qX34rzlz"   // örnek: "eyJhbGciOi..." ya da "sb_publishable_..."
};
