#!/bin/bash
# ==============================================================================
<<<<<<< HEAD
# DROPBEAR-KUR: Hepsi Bir Arada Dropbear SSH Kurulum ve Yonetim Betigi
=======
# DROPBEAR.SH: Hepsi Bir Arada Dropbear SSH Kurulum ve Yonetim Betigi
# Repo: https://github.com/ulas/dropbear
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
# Uyumluluk: Debian 11/12/13 & Ubuntu 20.04/22.04/24.04/26.04 LTS
# ==============================================================================

# Windows CRLF satir sonlarini otomatik temizle
if grep -q $'\r' "$0" 2>/dev/null; then
  sed -i 's/\r$//' "$0"
  exec bash "$0" "$@"
fi

set -e

MAIN_PORT="443"
EXTRA_PORTS="109 110"
ALLOW_ROOT="yes"
USE_F2B="no"
<<<<<<< HEAD
=======
BACKUP_DIR="/root/dropbear-yedek-$(date +%Y%m%d_%H%M%S)"
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)

if [ "$(id -u)" -ne 0 ]; then
  echo "[HATA] Lutfen root yetkisiyle calistirin: sudo bash $0"
  exit 1
fi

<<<<<<< HEAD
durum_goster() {
  echo ""
  echo "=== DROPBEAR VE SSH DURUMU ==="
  systemctl is-active --quiet dropbear && echo "Dropbear Servisi : AKTIF" || echo "Dropbear Servisi : PASIF"
  (systemctl is-active --quiet ssh 2>/dev/null || systemctl is-active --quiet sshd 2>/dev/null) && echo "OpenSSH Servisi  : AKTIF" || echo "OpenSSH Servisi  : PASIF"
  echo "--- Dinlenen Portlar ---"
  ss -tlnp 2>/dev/null | grep -E 'dropbear|sshd' || echo "Dinlenen port bulunamadi."
  echo "============================="
  echo ""
}

kurulum_yap() {
  echo "[1/5] Paketler kuruluyor..."
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -qq
  apt-get install -y -qq dropbear openssh-server ufw iproute2

=======
port_cakisma_kontrol() {
  for p in "$MAIN_PORT" $EXTRA_PORTS; do
    if ss -tlnp 2>/dev/null | grep -qE ":${p}\b" && ! ss -tlnp 2>/dev/null | grep -E ":${p}\b" | grep -q "dropbear"; then
      proc=$(ss -tlnp 2>/dev/null | grep -E ":${p}\b" | awk '{print $6}' | head -n 1)
      echo "[UYARI] Port ${p} su anda baska bir servis tarafindan kullaniliyor: ${proc:-bilinmiyor}"
    fi
  done
}

durum_goster() {
  echo ""
  echo "================ DROPBEAR VE SSH DURUMU ================"
  systemctl is-active --quiet dropbear && echo "Dropbear Servisi : AKTIF" || echo "Dropbear Servisi : PASIF"
  (systemctl is-active --quiet ssh 2>/dev/null || systemctl is-active --quiet sshd 2>/dev/null) \
    && echo "OpenSSH Servisi  : AKTIF" || echo "OpenSSH Servisi  : PASIF"
  if command -v fail2ban-client >/dev/null 2>&1 && systemctl is-active --quiet fail2ban; then
    echo "Fail2Ban Korumasi: AKTIF"
  fi
  echo "--- Dinlenen Portlar ---"
  ss -tlnp 2>/dev/null | grep -E 'dropbear|sshd' || echo "Dinlenen port bulunamadi."
  echo "--- Host Anahtarlari (/etc/dropbear) ---"
  ls -lh /etc/dropbear/dropbear_*_host_key 2>/dev/null || echo "Anahtar bulunamadi."
  echo "========================================================"
  echo ""
}

dropbear_ayar_yaz() {
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
  EXTRA_ARGS=""
  for p in $EXTRA_PORTS; do
    if [ "$p" != "$MAIN_PORT" ]; then
      EXTRA_ARGS="$EXTRA_ARGS -p $p"
    fi
  done
  if [ "$ALLOW_ROOT" = "no" ]; then
    EXTRA_ARGS="$EXTRA_ARGS -w"
  fi
  EXTRA_ARGS=$(echo "$EXTRA_ARGS" | xargs)

<<<<<<< HEAD
  echo "[2/5] /etc/default/dropbear yapilandiriliyor..."
  printf '%s\n' \
    "# Modern Dropbear Yapilandirmasi" \
=======
  printf '%s\n' \
    "# Modern Dropbear Yapilandirmasi - $(date '+%Y-%m-%d %H:%M')" \
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
    "DROPBEAR_PORT=$MAIN_PORT" \
    "DROPBEAR_EXTRA_ARGS=\"$EXTRA_ARGS\"" \
    "DROPBEAR_BANNER=\"/etc/issue.net\"" \
    "DROPBEAR_RSAKEY=\"/etc/dropbear/dropbear_rsa_host_key\"" \
    "DROPBEAR_ECDSAKEY=\"/etc/dropbear/dropbear_ecdsa_host_key\"" \
    "DROPBEAR_ED25519KEY=\"/etc/dropbear/dropbear_ed25519_host_key\"" \
    "DROPBEAR_RECEIVE_WINDOW=262144" > /etc/default/dropbear

<<<<<<< HEAD
=======
  if command -v ufw >/dev/null 2>&1; then
    ufw allow "$MAIN_PORT/tcp" >/dev/null 2>&1 || true
    for p in $EXTRA_PORTS; do
      ufw allow "$p/tcp" >/dev/null 2>&1 || true
    done
    systemctl is-active --quiet ufw && ufw reload >/dev/null 2>&1 || true
  fi
}

kurulum_yap() {
  port_cakisma_kontrol

  echo "[1/5] Mevcut ayarlar yedekleniyor: ${BACKUP_DIR}"
  mkdir -p "${BACKUP_DIR}"
  [ -f /etc/default/dropbear ] && cp /etc/default/dropbear "${BACKUP_DIR}/"
  [ -f /etc/ssh/sshd_config ] && cp /etc/ssh/sshd_config "${BACKUP_DIR}/"

  echo "[2/5] Paketler kuruluyor..."
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -qq
  apt-get install -y -qq dropbear openssh-server ufw iproute2

  echo "[3/5] /etc/default/dropbear ve host anahtarlari yapilandiriliyor..."
  dropbear_ayar_yaz

>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
  mkdir -p /etc/dropbear
  if [ ! -f /etc/dropbear/dropbear_ed25519_host_key ] && command -v dropbearkey >/dev/null 2>&1; then
    dropbearkey -t ed25519 -f /etc/dropbear/dropbear_ed25519_host_key >/dev/null
  fi

  [ ! -s /etc/issue.net ] && echo "Yetkisiz erisim yasaktir." > /etc/issue.net

<<<<<<< HEAD
  echo "[3/5] OpenSSH ayarlari guncelleniyor..."
  mkdir -p /etc/ssh/sshd_config.d
  if [ "$ALLOW_ROOT" = "yes" ]; then
    printf '%s\n' "PermitRootLogin yes" "PasswordAuthentication yes" > /etc/ssh/sshd_config.d/01-dropbear-custom.conf
=======
  echo "[4/5] OpenSSH ayarlari guncelleniyor..."
  mkdir -p /etc/ssh/sshd_config.d
  if [ "$ALLOW_ROOT" = "yes" ]; then
    printf '%s\n' "PermitRootLogin yes" "PasswordAuthentication yes" "KbdInteractiveAuthentication yes" > /etc/ssh/sshd_config.d/01-dropbear-custom.conf
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
  else
    printf '%s\n' "PermitRootLogin prohibit-password" "PasswordAuthentication yes" > /etc/ssh/sshd_config.d/01-dropbear-custom.conf
  fi

<<<<<<< HEAD
  echo "[4/5] Guvenlik duvari (UFW) portlari aciliyor..."
  if command -v ufw >/dev/null 2>&1; then
    ufw allow "$MAIN_PORT/tcp" >/dev/null 2>&1 || true
    for p in $EXTRA_PORTS; do
      ufw allow "$p/tcp" >/dev/null 2>&1 || true
    done
    systemctl is-active --quiet ufw && ufw reload >/dev/null 2>&1 || true
  fi

=======
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
  if [ "$USE_F2B" = "yes" ]; then
    echo "[EK] Fail2Ban kuruluyor..."
    apt-get install -y -qq fail2ban
    F2B_PORTS="$MAIN_PORT"
    for p in $EXTRA_PORTS; do F2B_PORTS="$F2B_PORTS,$p"; done
    printf '%s\n' \
      "[dropbear]" \
      "enabled = true" \
      "port = $F2B_PORTS" \
      "filter = dropbear" \
      "backend = systemd" \
      "maxretry = 5" \
<<<<<<< HEAD
      "bantime = 3600" > /etc/fail2ban/jail.d/dropbear.local
=======
      "bantime = 3600" \
      "findtime = 600" > /etc/fail2ban/jail.d/dropbear.local
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
    systemctl enable --now fail2ban >/dev/null 2>&1
    systemctl restart fail2ban >/dev/null 2>&1
  fi

  echo "[5/5] Servisler baslatiliyor..."
  systemctl daemon-reload
  systemctl enable dropbear >/dev/null 2>&1
  systemctl restart dropbear
  systemctl restart ssh 2>/dev/null || systemctl restart sshd 2>/dev/null || true

  echo "[OK] Kurulum tamamlandi!"
  durum_goster
}

<<<<<<< HEAD
=======
port_guncelle() {
  if [ ! -f /etc/default/dropbear ]; then
    echo "[HATA] Dropbear henuz kurulu degil. Once kurulum yapin."
    return
  fi
  read -rp "Yeni Ana Port [443]: " IN_MAIN
  MAIN_PORT="${IN_MAIN:-443}"
  read -rp "Yeni Ek Portlar (boslukla, yoksa 'yok') [109 110]: " IN_EXT
  if [ "$IN_EXT" = "yok" ]; then EXTRA_PORTS=""; else EXTRA_PORTS="${IN_EXT:-109 110}"; fi
  port_cakisma_kontrol
  dropbear_ayar_yaz
  systemctl restart dropbear
  echo "[OK] Portlar guncellendi (Ana: $MAIN_PORT, Ek: ${EXTRA_PORTS:-yok}) ve Dropbear yeniden baslatildi."
}

kullanici_yonetimi() {
  echo ""
  echo "--- SSH KULLANICI YONETIMI ---"
  echo " 1) Yeni Kullanici Ekle"
  echo " 2) Kullanici Sil"
  echo " 3) Mevcut Kullanicilari Listele"
  echo " 0) Geri Don"
  read -rp "Seciminiz: " K_SEC
  case "$K_SEC" in
    1)
      read -rp "Yeni kullanici adi: " K_ADI
      [ -z "$K_ADI" ] && echo "[HATA] Kullanici adi bos olamaz." && return
      adduser "$K_ADI"
      read -rp "Sudo yetkisi verilsin mi? (e/h): " K_SUDO
      if [ "$K_SUDO" = "e" ] || [ "$K_SUDO" = "E" ]; then
        usermod -aG sudo "$K_ADI"
        echo "[OK] $K_ADI kullanicisi sudo yetkisiyle eklendi."
      fi
      ;;
    2)
      read -rp "Silinecek kullanici adi: " S_ADI
      if [ -n "$S_ADI" ] && [ "$S_ADI" != "root" ]; then
        deluser --remove-home "$S_ADI" 2>/dev/null || userdel -r "$S_ADI"
        echo "[OK] $S_ADI silindi."
      else
        echo "[UYARI] Gecersiz kullanici adi."
      fi
      ;;
    3)
      echo "--- Sistemdeki Normal Kullanicilar ---"
      awk -F: '$3 >= 1000 && $1 != "nobody" {print $1}' /etc/passwd
      ;;
  esac
}

>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
kaldir() {
  echo "[UYARI] Dropbear kaldiriliyor..."
  systemctl stop dropbear 2>/dev/null || true
  systemctl disable dropbear 2>/dev/null || true
  apt-get remove -y --purge dropbear dropbear-bin dropbear-run 2>/dev/null || true
  rm -f /etc/ssh/sshd_config.d/01-dropbear-custom.conf
  rm -f /etc/fail2ban/jail.d/dropbear.local
  systemctl restart ssh 2>/dev/null || systemctl restart sshd 2>/dev/null || true
<<<<<<< HEAD
  echo "[OK] Dropbear kaldirildi."
}

kullanici_ekle() {
  read -rp "Yeni kullanici adi: " K_ADI
  [ -z "$K_ADI" ] && echo "[HATA] Kullanici adi bos olamaz." && return
  adduser "$K_ADI"
  read -rp "Sudo yetkisi verilsin mi? (e/h): " K_SUDO
  if [ "$K_SUDO" = "e" ] || [ "$K_SUDO" = "E" ]; then
    usermod -aG sudo "$K_ADI"
    echo "[OK] $K_ADI kullanicisi sudo yetkisiyle eklendi."
  fi
}

# Parametre ile dogrudan calistirma
case "${1:-}" in
  --auto)
    kurulum_yap
    exit 0
    ;;
  --status)
    durum_goster
    exit 0
    ;;
  --uninstall)
    kaldir
    exit 0
    ;;
esac

# Etkilesimli Menu
while true; do
  echo "=========================================="
  echo "   DROPBEAR SSH YONETIM MENUSU"
  echo "=========================================="
  echo " 1) Hizli Kurulum (Portlar: 443, 109, 110)"
  echo " 2) Ozel Port ve Guvenlik Ayariyla Kur"
  echo " 3) Yeni SSH Kullanicisi Ekle"
  echo " 4) Servis ve Port Durumunu Gor"
  echo " 5) Servisleri Yeniden Baslat"
  echo " 6) Dropbear'i Kaldir"
  echo " 0) Cikis"
  echo "=========================================="
=======
  systemctl restart fail2ban 2>/dev/null || true
  echo "[OK] Dropbear kaldirildi."
}

# ==============================================================================
# KOMUT SATIRI PARAMETRELERI
# ==============================================================================
if [ $# -gt 0 ]; then
  MODE="auto"
  while [ $# -gt 0 ]; do
    case "$1" in
      --auto)      MODE="auto"; shift ;;
      --ports)
        IFS=',' read -ra P_ARR <<< "${2:-443}"
        MAIN_PORT="${P_ARR[0]}"
        EXTRA_PORTS="${P_ARR[*]:1}"
        shift 2
        ;;
      --no-root)   ALLOW_ROOT="no"; shift ;;
      --fail2ban)  USE_F2B="yes"; shift ;;
      --status)    durum_goster; exit 0 ;;
      --uninstall) kaldir; exit 0 ;;
      -h|--help)
        echo "Kullanim: $0 [secenekler]"
        echo "  (parametresiz)        Etkilesimli yonetim menusunu acar"
        echo "  --auto                Varsayilanlarla (443, 109, 110) dogrudan kurar"
        echo "  --ports 443,109,110   Ozel port listesiyle kurar"
        echo "  --no-root             Root sifreli girisini kapatir"
        echo "  --fail2ban            Fail2Ban korumasini da kurar"
        echo "  --status              Aktif servis ve port durumunu gosterir"
        echo "  --uninstall           Dropbear'i sistemden kaldirir"
        exit 0
        ;;
      *) echo "[HATA] Bilinmeyen parametre: $1"; exit 1 ;;
    esac
  done
  kurulum_yap
  exit 0
fi

# ==============================================================================
# ETKILESIMLI YONETIM MENUSU
# ==============================================================================
while true; do
  echo "========================================================"
  echo "         DROPBEAR SSH HEPSI BIR ARADA YONETIM MENUSU"
  echo "========================================================"
  echo " 1) Hizli Kurulum (Portlar: 443, 109, 110)"
  echo " 2) Ozel Port ve Guvenlik Ayariyla Kur"
  echo " 3) Portlari Degistir (Sadece Port Guncelleme)"
  echo " 4) SSH Kullanici Yonetimi (Ekle / Sil / Listele)"
  echo " 5) Servis ve Port Durumunu Gor"
  echo " 6) Servisleri Yeniden Baslat"
  echo " 7) Dropbear'i Sistemden Kaldir"
  echo " 0) Cikis"
  echo "========================================================"
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
  read -rp "Seciminiz: " SECIM

  case "$SECIM" in
    1)
      MAIN_PORT="443"
      EXTRA_PORTS="109 110"
      ALLOW_ROOT="yes"
      USE_F2B="no"
      kurulum_yap
      ;;
    2)
      read -rp "Ana Port [443]: " IN_MAIN
      MAIN_PORT="${IN_MAIN:-443}"
      read -rp "Ek Portlar (boslukla, yoksa 'yok') [109 110]: " IN_EXT
      if [ "$IN_EXT" = "yok" ]; then EXTRA_PORTS=""; else EXTRA_PORTS="${IN_EXT:-109 110}"; fi
      read -rp "Root sifreli giris acik olsun mu? (e/h) [e]: " IN_ROOT
      if [ "$IN_ROOT" = "h" ]; then ALLOW_ROOT="no"; else ALLOW_ROOT="yes"; fi
      read -rp "Fail2Ban koruma kurulsun mu? (e/h) [h]: " IN_F2B
      if [ "$IN_F2B" = "e" ]; then USE_F2B="yes"; else USE_F2B="no"; fi
      kurulum_yap
      ;;
<<<<<<< HEAD
    3) kullanici_ekle ;;
    4) durum_goster ;;
    5)
=======
    3) port_guncelle ;;
    4) kullanici_yonetimi ;;
    5) durum_goster ;;
    6)
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
      systemctl restart dropbear
      systemctl restart ssh 2>/dev/null || systemctl restart sshd 2>/dev/null || true
      echo "[OK] Servisler yeniden baslatildi."
      ;;
<<<<<<< HEAD
    6)
=======
    7)
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
      read -rp "Onaylamak icin EVET yazin: " ONAY
      [ "$ONAY" = "EVET" ] && kaldir
      ;;
    0) exit 0 ;;
    *) echo "[UYARI] Gecersiz secim." ;;
  esac
<<<<<<< HEAD
done
=======
done
>>>>>>> 767dc79 (Guncelleme - 2026-12-05 23:06)
