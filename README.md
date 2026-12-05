<<<<<<< HEAD
# Dropbear kurulum betiği
=======
# Dropbear SSH Kurulum ve Yönetim Betiği (`ulas/dropbear`)
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)

Debian (11 / 12 / 13) ve Ubuntu (20.04 / 22.04 / 24.04 / 26.04 LTS) sistemler için tek dosyalık modern **Dropbear SSH** kurulum ve yönetim betiği.

## Özellikler

- **Hepsi Bir Arada Tek Betik:** Harici yapılandırma dosyası gerektirmez; `/etc/default/dropbear` ve OpenSSH drop-in yapılandırmasını otomatik oluşturur.
- **Çoklu Port ve Çakışma Kontrolü:** Varsayılan olarak `443`, `109` ve `110` portlarını dinler; kurulum öncesi port çakışmalarını denetler ve UFW kurallarını otomatik açar.
- **Modern Güvenlik:** Ed25519 host anahtarı üretimi, isteğe bağlı root parola kilidi (`--no-root`) ve Fail2Ban brute-force koruması (`--fail2ban`) sunar.
- **Dahili Yönetim Menüsü:** Hızlı kurulum, özel kurulum, anlık port güncelleme, SSH kullanıcı yönetimi, durum kontrolü ve temiz kaldırma seçenekleri içerir.

## Hızlı Kurulum (Portlar: 443, 109, 110)

```bash
<<<<<<< HEAD
apt-get update && apt-get install -y curl && curl -fsSL https://raw.githubusercontent.com/ulas/dropbear-kur/main/dropbear-kur.sh -o dropbear.sh && chmod +x dropbear.sh && ./dropbear.sh --auto
=======
apt-get update && apt-get install -y curl && curl -fsSL https://raw.githubusercontent.com/ulas/dropbear/main/dropbear.sh -o dropbear.sh && chmod +x dropbear.sh && ./dropbear.sh --auto
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
```

*(Not: GitHub deponuzun varsayılan dalı `master` ise bağlantıdaki `/main/` kısmını `/master/` olarak kullanın.)*

## Yönetim Menüsü ve Komut Satırı Parametreleri

```bash
<<<<<<< HEAD
./dropbear.sh              # Etkileşimli yönetim menüsünü açar
./dropbear.sh --auto       # Varsayılan portlarla (443, 109, 110) kurulum yapar
./dropbear.sh --status     # Aktif servis ve port durumunu gösterir
./dropbear.sh --uninstall  # Dropbear'ı sistemden kaldırır
=======
./dropbear.sh                     # Etkileşimli yönetim menüsünü açar
./dropbear.sh --auto              # Varsayılan portlarla (443, 109, 110) kurulum yapar
./dropbear.sh --ports 443,8443    # Özel portlarla kurulum yapar
./dropbear.sh --no-root           # Root şifreli girişini kapatır
./dropbear.sh --fail2ban          # Fail2Ban korumasını da kurar
./dropbear.sh --status            # Aktif servis ve port durumunu gösterir
./dropbear.sh --uninstall         # Dropbear'ı sistemden kaldırır
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
```

## Yeni SSH Kullanıcısı Ekleme

Menüdeki **4. seçenek** üzerinden veya doğrudan terminalden yeni kullanıcı ekleyebilirsiniz:

```bash
adduser kullaniciadi
usermod -aG sudo kullaniciadi
```
