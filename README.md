# Ders Defteri

Özel ders yoklama ve ödeme takibi. Tek sayfalık statik site; veriler Supabase'te, giriş yapan kişiye özel tutulur.

## Kurulum

### 1. Supabase tablosu
Supabase panelinde **SQL Editor → New query**, `supabase/schema.sql` dosyasının tamamını yapıştır ve **Run**'a bas.

### 2. Kullanıcı hesabı
- **Authentication → Users → Add user → Create new user**: e-posta ve şifreni yaz, **Auto Confirm User** işaretli olsun.
- **Authentication → Sign In / Providers**: **Allow new users to sign up** kapalı olsun. Böylece siteyi bulan başka biri hesap açamaz.

### 3. Yayınlama (Vercel)
- vercel.com → **Add New → Project** → bu depoyu (`dersdefteri`) seç → **Deploy**. Ayar gerekmez (Framework: Other).

### 4. Eski verileri aktarma
İlk girişte "Yedek dosyasını seç" ile `ders-defteri-yedek.json` dosyasını seç.

## Notlar
- Sayfadaki `sb_publishable_…` anahtarı herkese açık olmak için tasarlanmıştır; veriyi koruyan şey `schema.sql` içindeki satır düzeyi güvenlik (RLS) kurallarıdır.
- **Gizli (`sb_secret_…`) anahtarı asla bu depoya koyma.**
- Altta "Yedek indir" ile istediğin zaman JSON yedek alabilirsin.
- Telefonda Safari → Paylaş → **Ana Ekrana Ekle** ile uygulama gibi açılır.
