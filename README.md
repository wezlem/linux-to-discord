# linux-to-discord

Bir klasöre yeni `.txt` dosyası düşünce, onu otomatik Discord kanalına atan küçük bir script.

Periyodik kontrol falan yapmıyor, Linux'un `inotify` özelliğiyle klasörü dinliyor ve dosya gelir gelmez tetikleniyor.

## Nasıl çalışıyor

Klasöre dosya düşer → script anında fark eder → webhook ile Discord'a gönderir.

Bot kurmaya, token'a falan gerek yok, sadece kanaldan alınan bir webhook linki kullanılıyor.

## Gerekenler

- Linux sunucu (VPS)
- `inotify-tools`
- `curl`
- Discord webhook linki

## Kurulum

1. inotify-tools'u kur:
   ```
   sudo apt update && sudo apt install inotify-tools -y
   ```

2. Discord'da webhook oluştur (Kanal Ayarları → Entegrasyonlar → Webhook'lar → Yeni Webhook), linki kopyala.

3. `izle.sh` içindeki iki satırı doldur:
   ```
   WEBHOOK_URL="https://discord.com/api/webhooks/XXXX/YYYY"
   KLASOR="/root/Downloads"
   ```

4. Çalıştırılabilir yap:
   ```
   chmod +x izle.sh
   ```

5. Elle test et:
   ```
   ./izle.sh
   ```
   Klasöre bir `.txt` bırak, Discord'a düşüyor mu bak. Çalıştıysa `Ctrl+C`.

6. pm2 ile kalıcı çalıştır:
   ```
   pm2 start izle.sh --name "dosya-izleyici" --interpreter bash
   pm2 save
   ```

## Neden close_write + moved_to

`close_write`, dosya yazımı bitip kapandığında tetikleniyor — yarım/bozuk dosya gönderilmesin diye. `moved_to` da bazı indirme yöntemlerinin dosyayı önce geçici adla indirip sonra gerçek adına taşıması durumunu yakalıyor.

## Neden webhook, bot değil

İş tek yönlü, sadece "gönder" var. Webhook için token, login, sürekli bağlantı falan gerekmiyor — kanaldan link alıp `curl` ile atman yeterli. İleride komut alma gibi bir ihtiyaç çıkarsa bot mantıklı olur, şu an için gereksiz.

## Not

Webhook linkini kimseyle paylaşma, ele geçiren o kanala istediğini gönderebilir. Script şu an sadece `.txt` dosyalarına bakıyor, başka uzantı istersen script içindeki filtre satırını değiştir.
