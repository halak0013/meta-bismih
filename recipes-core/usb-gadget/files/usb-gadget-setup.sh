#!/bin/bash
# filepath: /home/bismih/projelerimiz3/yocto_workspace/.distrobox/yocto-labs/meta-bismih/recipes-core/usb-gadget/files/usb-gadget-setup.sh

# USB Gadget Ethernet kurulumu
modprobe libcomposite

GADGET_DIR="/sys/kernel/config/usb_gadget"
GADGET_NAME="g1"
GADGET_PATH="$GADGET_DIR/$GADGET_NAME"

# Önceki konfigürasyonu temizle
[ -d "$GADGET_PATH" ] && {
    echo "" > "$GADGET_PATH/UDC"
    rm -f "$GADGET_PATH/configs/c.1/ecm.usb0"
    rmdir "$GADGET_PATH/configs/c.1/strings/0x409" 2>/dev/null
    rmdir "$GADGET_PATH/configs/c.1" 2>/dev/null
    rmdir "$GADGET_PATH/functions/ecm.usb0" 2>/dev/null
    rmdir "$GADGET_PATH/strings/0x409" 2>/dev/null
    rmdir "$GADGET_PATH" 2>/dev/null
}

# Gadget oluştur
mkdir -p "$GADGET_PATH"
cd "$GADGET_PATH"

# USB descriptor'ları ayarla
echo 0x1d6b > idVendor
echo 0x0104 > idProduct
echo 0x0100 > bcdDevice
echo 0x0200 > bcdUSB

# String descriptor'lar
mkdir -p strings/0x409
echo "fedcba9876543210" > strings/0x409/serialnumber
echo "BeagleY-AI" > strings/0x409/manufacturer
echo "USB Ethernet Gadget" > strings/0x409/product

# Konfigürasyon oluştur
mkdir -p configs/c.1/strings/0x409
echo "Config 1: ECM network" > configs/c.1/strings/0x409/configuration
echo 250 > configs/c.1/MaxPower

# ECM fonksiyonu oluştur
mkdir -p functions/ecm.usb0
echo "02:11:22:33:44:55" > functions/ecm.usb0/host_addr
echo "02:11:22:33:44:56" > functions/ecm.usb0/dev_addr

# Fonksiyonu konfigürasyona bağla
ln -s functions/ecm.usb0 configs/c.1/

# UDC'yi bul ve gadget'ı etkinleştir
UDC=$(ls /sys/class/udc | head -n1)
[ -n "$UDC" ] && echo "$UDC" > UDC

# Ağ arayüzünü yapılandır
sleep 3
ip link set usb0 up
ip addr add 192.168.7.2/24 dev usb0
ip route add default via 192.168.7.1 dev usb0

echo "USB Gadget Ethernet kuruldu: usb0 = 192.168.7.2"