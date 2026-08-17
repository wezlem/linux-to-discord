# linux-to-discord

![](https://media1.tenor.com/m/beB5rMzDSPkAAAAd/penguin-cute-penguin.gif)


Bir klasöre yeni `.txt` dosyası düşünce, onu otomatik Discord kanalına atan küçük bir script.

Periyodik kontrol falan yapmıyor, Linux'un `inotify` özelliğiyle klasörü dinliyor ve dosya gelir gelmez tetikleniyor.

## Nasıl çalışıyor

Klasöre dosya düşer > script anında fark eder > webhook ile Discord'a gönderir.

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

2. Discord'da webhook oluştur, kanal seç, linki kopyala.

3. `leone.sh` içindeki iki satırı doldur:
   ```
   WEBHOOK_URL="https://discord.com/api/webhooks/XXXX/YYYY"
   KLASOR="/root/Downloads"
   ```

4. Çalıştırılabilir yap:
   ```
   chmod +x leone.sh
   ```

5. Elle test et:
   ```
   ./leone.sh
   ```
   Klasöre bir `.txt` bırak, Discord'a düşüyor mu bak. Çalıştıysa `Ctrl+C`.

6. pm2 ile kalıcı çalıştır:
   ```
   pm2 start izle.sh --name "istedigin-nick" --interpreter bash
   pm2 save
   ```

## inotify olayları

`close_write`, dosya yazımı bitip kapandığında tetikleniyor — yarım/bozuk dosya gönderilmesin diye. `moved_to` da bazı indirme yöntemlerinin dosyayı önce geçici adla indirip sonra gerçek adına taşıması durumunu hallediyor.

## Neden webhook, bot değil

İş tek yönlü, sadece "gönder" var. Webhook için token, login, sürekli bağlantı falan gerekmiyor — kanaldan link alıp `curl` ile atman yeterli. İleride komut alma gibi bir ihtiyaç çıkarsa bot mantıklı olur, şu an için gereksiz.

## Not

Webhook linkini kimseyle paylaşma. Patlarsın.
