#!/bin/bash
# EŞŞYUSOS Güvenlik ve Görünüm Optimizasyon Betiği
# Bu betik, ISO derlenirken chroot ortamında çalıştırılarak sistemi Yusuf abiye özel hale getirir.

echo "=== EŞŞYUSOS Güvenlik ve Tasarım Ayarları Uygulanıyor ==="

# 1. Güvenlik Duvarı (UFW) Aktifleştirme
echo "[*] Güvenlik duvarı yapılandırılıyor..."
ufw default deny incoming
ufw default allow outgoing
ufw enable

# 2. Gereksiz Telemetri ve Log Servislerinin Temizlenmesi
echo "[*] Telemetri ve gereksiz arka plan servisleri temizleniyor..."
apt-get purge -y apportwho else whoopsie || true

# 3. Görünüm Ayarları (XFCE / Windows 8.1 Havası için hazırlık)
echo "[*] XFCE Windows 8.1 tema dizinleri hazırlanıyor..."
mkdir -p /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/

# Yusuf abiye özel karşılama mesajı (.bashrc)
cat << 'EOF' >> /etc/skel/.bashrc

# EŞŞYUSOS Özel Karşılama
clear
echo "=================================================="
echo "          E Ş Ş Y U S O S  v0.1                   "
echo "      Yusuf Abinin Resmi İşletim Sistemi          "
echo "=================================================="
echo ""
fastfetch || neofetch
echo ""
EOF

echo "=== EŞŞYUSOS Özelleştirmeleri Tamamlandı! ==="
