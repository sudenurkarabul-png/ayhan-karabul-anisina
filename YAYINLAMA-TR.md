# Yayınlama ve ortak anı/fotoğraf kayıtları

Bu sayfa GitHub Pages üzerinde yayımlanabilir. Ziyaretçi yazılarının ve fotoğraflarının herkeste görünmesi için Supabase gerekir.

## 1. Supabase projesi oluşturun

1. [Supabase](https://supabase.com/) hesabı açıp yeni bir proje oluşturun.
2. Proje açılınca **SQL Editor** bölümüne gidin.
3. Bu klasördeki `supabase-setup.sql` dosyasının tamamını yapıştırıp çalıştırın.
4. Proje ayarlarından **Project URL** ve **anon/public (publishable) key** değerlerini alın.
5. `supabase-config.js` dosyasındaki iki `PASTE_..._HERE` değerini kendi bilgilerinizle değiştirin. **Service role/secret key kullanmayın.**

Supabase anahtarlarıyla ilgili resmi yönergeler: [Supabase JavaScript kurulumu](https://supabase.com/docs/reference/javascript/installing).

## 2. GitHub Pages'te yayımlayın

1. GitHub hesabınızda yeni bir **public** repository oluşturun.
2. `sayfa` klasörünün içindeki tüm dosya ve klasörleri repository'nin köküne yükleyin. `images`, `audio`, `index.html`, `supabase-config.js` ve `supabase-setup.sql` birlikte kalmalı.
3. Repository'de **Settings → Pages** bölümünü açın.
4. Kaynak olarak `Deploy from a branch`, dal olarak `main`, klasör olarak `/(root)` seçip kaydedin.
5. GitHub Pages adresi hazır olduğunda o adresi QR koda çevirebiliriz.

GitHub Pages yönergeleri: [Yayın kaynağını yapılandırma](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).

## Görünürlük

Bu ayarda anılar, adlar ve ziyaretçilerin yüklediği fotoğraflar siteyi açan herkese görünür. GitHub repository'si de public olduğu için sayfa dosyaları, aile fotoğrafları ve ses dosyası indirilebilir olur. Ziyaretçi formu paylaşım öncesi onay kutusu gösterir. Supabase anon/public key, kısıtlı RLS politikalarıyla kullanılır; gizli service-role key sayfaya konmamalıdır.
